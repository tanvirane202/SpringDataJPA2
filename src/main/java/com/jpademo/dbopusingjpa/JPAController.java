package com.jpademo.dbopusingjpa;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.jpademo.dbopusingjpa.entities.Account;
import com.jpademo.dbopusingjpa.services.AccountServices;

@Controller
public class JPAController {
	@Autowired
	private AccountServices accserv;
	@GetMapping("/")
public String homePage()
{
	return "index.jsp";
}
	@PostMapping("/addacc")
	public String addAccount(Account obj,Model m)
	{
		String status=accserv.addNewAccount(obj);
		m.addAttribute("msg","New Account Creation...");
		m.addAttribute("status",status);
		return "ActivityStatus.jsp";
	}
	@GetMapping("/close")
	public String close()
	{
		return "CloseForm.jsp";
	}
	@PostMapping("/closeacc")
	public String closeAccount(int accno,Model m)
	{
	String status;
	status=accserv.deleteAccount(accno);
	m.addAttribute("status",status);
	m.addAttribute("msg","Closing Account...");
	return "ActivityStatus.jsp";
	}
	@GetMapping("/deposit")
	public String deposit()
	{
		return "DepositForm.jsp";
	}
	@PostMapping("/depoamt")
	public String amtDepo(int accno,int amount,Model m)
	{
		String stat=accserv.depoAmount(accno,amount);
		m.addAttribute("status",stat);
		m.addAttribute("msg","Deposit Amount...");
		return "ActivityStatus.jsp";
		
	}
	@GetMapping("/search")
	public String search()
	{
		return "search.jsp";
	}
	@PostMapping("/searchno")
	public String searchNumber(int accno,Model m)
	{
		Account obj=accserv.searchOnNumber(accno);
		m.addAttribute("data",obj);
		return "SearchNumberResult.jsp";
	}
	@GetMapping("/report")
	public String reportAccount(Model m)
	{
		List<Account>list=accserv.getAllAccounts();
		m.addAttribute("acclist",list);
		return "AccountReport.jsp";
	}
	@GetMapping("/withdraw")
	public String withdrawAmt()
	{
		return "withdraw.jsp";
	}
	@PostMapping("/withdrawAmt")
	public String amtWithdraw(int accno,int amount,Model m)
	{
		String st=accserv.withdrawAmount(accno,amount);
		m.addAttribute("status",st);
		m.addAttribute("msg","withdraw amount....");
		return "ActivityStatus.jsp";
		
	}
	@GetMapping("/transfer")
	public String transferAmount()
	{
		return "transfer.jsp";
	}
	@PostMapping("/transferamt")
	public String transfer(int fno,int tno,int amount,Model m)
	{
		String s=accserv.transferAmount(fno,tno,amount);
		m.addAttribute("msg","Transfer Data Succesfully...");
		m.addAttribute("f",fno);
		m.addAttribute("t",tno);
		m.addAttribute("amt",amount);
		m.addAttribute("status",s);
		return "transferResult.jsp";
	}
}
