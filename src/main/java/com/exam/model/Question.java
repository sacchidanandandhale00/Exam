package com.exam.model;

public class Question {
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getQue() {
		return que;
	}
	public void setQue(String que) {
		this.que = que;
	}
	public String getOp_a() {
		return op_a;
	}
	public void setOp_a(String op_a) {
		this.op_a = op_a;
	}
	public String getOp_b() {
		return op_b;
	}
	public void setOp_b(String op_b) {
		this.op_b = op_b;
	}
	public String getOp_c() {
		return op_c;
	}
	public void setOp_c(String op_c) {
		this.op_c = op_c;
	}
	public String getOp_d() {
		return op_d;
	}
	public void setOp_d(String op_d) {
		this.op_d = op_d;
	}
	public String getCorr_a() {
		return corr_a;
	}
	public void setCorr_a(String corr_a) {
		this.corr_a = corr_a;
	}
	private int id;
	private String que,op_a,op_b,op_c,op_d,corr_a;
}
