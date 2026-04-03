package com.jpademo.dbopusingjpa.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jpademo.dbopusingjpa.entities.Account;
import com.jpademo.dbopusingjpa.repositories.AccountRepository;

@Service
public class AccountServices {
	@Autowired
	private AccountRepository accRepo;
public String addNewAccount(Account obj)
{
	String status;
	try
	{
	accRepo.save(obj);
	status="success";
	}
	catch(Exception e)
	{
		status="failed";
	}
   return status;
}
public String deleteAccount(int accno)
{
	String status=" ";
	Account obj=accRepo.findByAccno(accno);
	if(obj!=null)
	{
		System.out.println(obj.getName());
		System.out.println(obj.getBalance());
		accRepo.delete(obj);
		status="success";
	}
	else
	{
		System.out.println("Not Found..");
		status="failed";
	}
	return status;
}
public String depoAmount(int no,int amt)
{
	Account obj=accRepo.findByAccno(no);
	String status;
	if(obj!=null)
	{
		System.out.println(obj.getBalance());
		obj.setBalance(obj.getBalance()+amt);
		System.out.println(obj.getBalance());
		accRepo.save(obj);
		status="success";
	}
	else
	{
		status="failed";
		
	}
	return status;
}
public Account searchOnNumber(int accno)
{
	Account obj=accRepo.findByAccno(accno);
	if(obj==null)
	{
		obj=new Account();
		obj.setAccno(accno);
		obj.setName("Not Found");
		obj.setAcctype("NA");
		obj.setBalance(0);
	}
	return obj;
}
public List<Account> getAllAccounts()
{
	List<Account>list=accRepo.findAll();
	return list;
}
public String withdrawAmount(int no,int amt)
{
	String status;
	Account obj=accRepo.findByAccno(no);
	if(obj!=null)
	{
		System.out.println(obj.getBalance());
		obj.setBalance(obj.getBalance()-amt);
		System.out.println(obj.getBalance());
		accRepo.save(obj);
		status="success";
	}
	else
	{
		status="failed";
	}
	return status;
}
public String transferAmount(int fromno,int tono,int amt)
{
	String status;
	Account obj=accRepo.findByAccno(fromno);
	Account obj1=accRepo.findByAccno(tono);
	
	if(obj!=null || obj1!=null)
	{
		if(amt<=0)
		{
			status="failed to transfer";
		}
		else if(obj.getBalance()<amt)
		{
			status="Insufficient balance";
		}
	else
	{
		System.out.println(obj.getBalance());
		obj.setBalance(obj.getBalance()-amt);
		obj1.setBalance(obj1.getBalance()+amt);
		accRepo.save(obj);
		accRepo.save(obj1);
		status="success";
	}

}
	else
	{
		status="Failed";
	}
	return status;
}
}
