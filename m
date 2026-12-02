Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250790;
	b=FcmnfIdRqxXiKJ7ijPJY52F+u6gIfbZpBvHeeEOMJPxHs2VxUzW9Jep39a92U1unK20v
	 cLyzA5p3kv2tY5WAgswG4MT8phtBOZHRknI5M+UYj8Bn11M1Xrl1lNAL31hwMjVQYs0LB
	 zoM2sOYPsjLO4acc7chluU+/2m/Grz2Z1ZRsTjrT54s/Unqi/t8qjK35c1bVbgkNd5EgJ
	 EvQRDcqsiOO9DnBkGzuY9sJWwNt8vYiO6i4b0vn9FftV20tM/wj5juI3zYgAf+fZwRdLF
	 e5BAPJYL71W6Ns4mlxzTHVoKAq58o/Gm+HW9xIjpd7DW88Is9dW3ee64Xfs6ZwGj78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250790;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=CpjwRIZrWIfycqYBIuzrq7Me63OzckOaSjzqm13y+iI=;
	b=L5fkWNcEpU7I+Gc/PRhyB9TagnQVcShndSUsBHaV+b0W6YLHJ+3JFcwimpC2L7/9B57S
	 rLwrils/TEGdxj1MJHNna2vWkAqcGzUsRwaTW63dnJ8GfLbsdlUc4niQ6/+5vufuj866a
	 F8gfSRoH4IWU2TwfAW0Py7n03q6X7GHJF/Dgn26BmQx9Gw315WF8EUWFgYHmgXcPYxeei
	 2/Ew436eR/tiHvrlBYPqA1LWp0fIgMvntnt5/4OyrSwS3OcvRr5WnAab+wxq4OOYVtgHF
	 fqqgDJxRWLtazeO0eh0ViYrDLyoJVP03tvMc9IHsBBdLerQtohdMy+iwRDpzA+v6Kuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=tifRaUlR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MJrpE4Mg;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FF1606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=tifRaUlR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MJrpE4Mg
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id E8576EC0319
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:33:08 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 17:33:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796250777;
	 x=1796337177; bh=CpjwRIZrWIfycqYBIuzrq7Me63OzckOaSjzqm13y+iI=; b=
	tifRaUlR5LW8eDu38eiBy57rLKl/ZqD9YlqQDjLkKcUPq6guUXL0Z6vnqeRtsmg/
	1MG5B78tKe4aVkoilJCUljx6OxO8lJeVI3/neDsyofHQH99l3YlnyQL02RLTGKo3
	yDNRU/OI9+IddWwcU8zANUDCBimajgM8Hm6zB1DSJ9efAQHtMIA5QlEN9myUVniC
	yHCET+7ymmht/Yorq2zvzKihHhy16QURvRNA1oplEh+ZbYJdZxJlhpXRwxbVCQ/X
	yvePi7n57vwTgjpvaBSDI+n06SdloW/xKTuvTWwdytJ4TPpdmJqnfLalc6KnDyS6
	44KLVFxrZz4eos6bDlpRrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796250777; x=
	1796337177; bh=CpjwRIZrWIfycqYBIuzrq7Me63OzckOaSjzqm13y+iI=; b=M
	JrpE4Mg+kR0kZfxk2fgrD5RtYvXrfq/WDdmHlcSfep5GmxHxZHrwbTfJzL983BAM
	+tc+JeZX7++McT0xMPmLSUFXufovCm8cUxUJR3FVVjM8ZcqPzpxExM1Dc/NaIBi6
	ugKUNKflSRbuqHIeA99AJPJh28J9wVYu2fa4K1PpLjEdR+lmZIhC54pUDnVpHb3k
	E3MUzsRWL/NTVjHHZaUCgEqxOT+8MTUMMUd5yz0jkn/9BDKXbfWw0IOnXSblx2+D
	ayDP+mzRPg1ZFMtcYKAfbgrwmoRChJiRtCTb9wuy4FtbuOemymFAXJbT8ufqAx4Q
	GzYQ59JTUQ9MLfKpC1tdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796250777; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:L/kSpRJeZXezW9DCyPYkeTigWDG2X557mZXERX7NC1mYFG3
	oBVIfVko+CAOye9vo23Q46/rU5pCLsGIMH2392tK4RFhnrXtsr/fW8kltMTk4H/L
	nF6gj4Anb8VM5CR7TSjiriAuPqP8YSIfA8af0dW0TJjiwH6we0rJnH5Kf+Avdl3j
	+ghB/yr5xMM7GB59i0dJhkTP1KF1R/LV94q+39kTzOQfN+M9gUsISjRKSsw5Ze4d
	0CyE0vnIOwDNF/SNLZNzJlFYr1QB1EW8mAdIHUY5GZKJywQKelVzOdXz4Q8jN2vb
	Pd+kdgkbUr2ZjxWcQ5zLB/P33Px8MUmSLuExE4Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mBVYrn+fGAEfMH4gFUQ0qK+XwBm5w3cNhiH+EE3XBvc=:n91kaMmKBDic1QL64kbuoUltglDAGhc0g0iKAMpaWrY=;
X-ME-Sender: <xms:kZwQa2_eBIjezScvQsxqznoijyfi7KoQxKg1Y2Tqa9-C62u7sGxrWw>
    <xme:kZwQaxhDzXVR2mprHromSf7dm5sgP3oYMdhOxnWO6nMMdqi9ixLI6O7n7fn6QxiGJ
    ttXaH797OQLDNA4TTgG_T5SKQrYk0BrwAcjJuvd5hcG6EKIx3JBpEli>
X-ME-Proxy-Cause: dmFkZTG151DxFomfyaaUc8Vr+0gpyYaZuIUSNdSCznB/DoquuZqqqqHMCXuGW1m+dWuBhc
    BOqsNO9c9isLHRNqwk47gptFQV4kHUXZTKfqLzgueL/rIOoWXLCG/EBQTDYworb5a9jP7s
    BcmzCaf8DlKRsl9LAfiJ9ikXxAzeXu3zu0Rx+7zSK12p0IHwHGxDRtgoxqKKO7TLXUVR73
    yZcvZf87xzyvM+lPdIQELpPQXN88oP5h98iinMEfFGH69/+Qs02i1GDjJ81ISEFypQOeF8
    y+vadKUuWZberl4V+lWPTe4w52HcORpMhpqPzuG++Q9MOzi7UxjR8avPrg7Y8SFEvNAiOW
    CR+X3QZ4cs/0fyPRH8HGyyzGd3fuR7booxbwyqAfTfpKRbgMNPjiNkXmPgx8u+Vs3gjnag
    1d1YIA+ZZxcZcXk/hMjwR1i03tLvDxGz7asvyyO69JR3wK/LO5Sa+IAiuDGJv/w0aDA30q
    HJ/9RNAXBnKoIeYJBhf+kBHvy44SsbPo9BAKKvWm+VXm8AU5RQ9v8XLcdyIZfhNUftKEEa
    gfXU4Zy93iuEnVr1Ou/I01LNxK5kkecw4/yFI8mWU0kQiSHYzdvC7ekJ7IDeTBx/VMt6dj
    gY8hYgSFhxCnNdppmTk1AS2wntIDxl+d9uSUXAklcfR1C08Y0d7WMNByHx/w
X-ME-Proxy: <xmx:lJwQa4N7aLdk9T2uCWrUFoPyjHwcS0qzIlKfeXxeQQImZt4U--vjbg>
    <xmx:lJwQa4A-p8Zn0MmVNhea-nG9zwHYtot1hXTNHU10g8wmLA0g-ifHmg>
    <xmx:lJwQa4X5yHkzQAcwbmP59wFci07JkVNOpaLxfKLL1FYHbkp2kIHKNA>
    <xmx:lJwQa8c6PugbAw8Mz5yUy4-Gj5RXreeGkPdcUCwT2yxTeY7pXMQMuw>
    <xmx:mZwQa3LkbvbLO_VPTIF27WaazqW-N-sY-ljh36bHf4OLKjbZ0KekoVfS>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5109232A009C; Wed,  2 Dec 2026 17:32:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9vGrpSISmWg
Date: Wed, 02 Dec 2026 23:32:09 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Arnd Bergmann" <arnd@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, apais@microsoft.com,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Fuad Tabba" <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
 "Joey Gouly" <joey.gouly@arm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Navneet Singh" <navneetsingh@microsoft.com>,
 "Oliver Upton" <oupton@kernel.org>, rlmenge@gmail.com,
 "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>,
 "Steffen Eiden" <seiden@linux.ibm.com>,
 "Suzuki K Poulose" <suzuki.poulose@arm.com>,
 "Sven Schnelle" <sven@linux.ibm.com>, "Will Deacon" <will@kernel.org>,
 "Yicong Yang" <yangyicong@hisilicon.com>,
 "Zenghui Yu" <yuzenghui@huawei.com>, "Zhou Wang" <wangzhou1@hisilicon.com>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <0b51ebd4-f7a2-4300-a127-ac6617b8bbbe@app.fastmail.com>
In-Reply-To: <aw2xOFFqAXsx_Nqd@arm.com>
References: <20261126155339.1349218-1-arnd@kernel.org>
 <20261126155339.1349218-2-arnd@kernel.org> <aw2xOFFqAXsx_Nqd@arm.com>
Subject: Re: [PATCH v2 1/3] arm64: dynamically enable st64bv0 for SVA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 18:24, Catalin Marinas wrote:
> Hi Arnd,
>
> (BTW, you dropped all cc from the cover letter in subsequent patches,
> re-adding them; forgot --cc-cover?)

Thanks for adding them, indeed I forgot.

> On Thu, Nov 26, 2026 at 04:53:37PM +0100, Arnd Bergmann wrote:
>> diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
>> index 12a500181291..56b4b68407a9 100644
>> --- a/arch/arm64/include/asm/el2_setup.h
>> +++ b/arch/arm64/include/asm/el2_setup.h
>> @@ -93,6 +93,9 @@
>>  	cmp	x1, #ID_AA64ISAR1_EL1_LS64_LS64_V
>>  	b.lt	.Lset_hcrx_\@
>>  	orr	x0, x0, #HCRX_EL2_EnASR
>> +	cmp	x1, #ID_AA64ISAR1_EL1_LS64_LS64_ACCDATA
>> +	b.lt	.Lset_hcrx_\@
>> +	orr	x0, x0, #HCRX_EL2_EnAS0
>
> As reported by Siddharth (and Sashiko), we need to disable the
> ACCDATA_EL1 fine-grained traps (HFG{R,W}TR_EL2.nACCDATA_EL1) in
> __init_el2_fgt, similar to the existing PIE/POE/GCS blocks. Otherwise on
> an nVHE/pKVM host the ACCDATA_EL1 write in try_enable_st64bv0() traps to
> EL2 and hits the BUG() in handle_trap(). We should also add a note in
> booting.rst for cases where the kernel is entered at EL1 (HCRX_EL2.EnAS0
> and the nACCDATA_EL1 bits).

Ok, I think I understand the logic now. Does this version make sense?:

index 56b4b68407a9..fd6e06bdacfb 100644
--- a/arch/arm64/include/asm/el2_setup.h
+++ b/arch/arm64/include/asm/el2_setup.h
@@ -397,6 +397,15 @@
 	orr	x0, x0, #HFGRTR_EL2_nGCS_EL0_MASK
 
 .Lskip_gce_fgt_\@:
+	mrs_s	x1, SYS_ID_AA64ISAR1_EL1
+	ubfx	x1, x1, #ID_AA64ISAR1_EL1_LS64_SHIFT, #4
+	cmp	x1, #ID_AA64ISAR1_EL1_LS64_LS64_ACCDATA
+	b.lt	.Lskip_ls64_accdata_\@
+
+	/* Disable traps of access to ACCDATA_EL1 register */
+	orr	x0, x0, #HFGRTR_EL2_nACCDATA_EL1
+
+.Lskip_ls64_accdata_\@:
 
 .Lset_fgt_\@:
 	msr_s	SYS_HFGRTR_EL2, x0

>>  switch_mm(struct mm_struct *prev, struct mm_struct *next,
>>  	  struct task_struct *tsk)
>> @@ -254,6 +269,8 @@ switch_mm(struct mm_struct *prev, struct mm_struct *next,
>>  	if (prev != next)
>>  		__switch_mm(next);
>>  
>> +	switch_iommu_mm(next, tsk);
>
> I don't think switch_mm() is the right place for this. Even if the PASID
> is per-mm, this function is about per-thread state (EnAS0, ACCDATA_EL1).
> I'd prefer something like ls64_accdata_thread_switch() called from
> __switch_to().

Right, that does seem more consistent. I was trying to be clever and
only change it when the mm changes, but __switch_to() is clearly the
right place here to avoid inconsistent state.

>> + */
>> +static bool try_enable_st64bv0(struct pt_regs *regs, unsigned long esr)
> Nit: are regs and esr used in later patches? They are unused here.

I've removed them now.

>> +
>> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
>> +{
>> +	switch (ESR_ELx_ISS(esr)) {
>> +	case ESR_ELx_ISS_OTHER_ST64BV0:
>> +		if (!system_supports_ls64_accdata())
>> +			break;
>> +
>> +		if (try_enable_st64bv0(regs, esr))
>> +			return;
>> +
>> +		force_signal_inject(SIGBUS, BUS_OBJERR, regs->pc, 0);
>> +		break;
>
> As mentioned by Sashiko, with this 'break' we end up injecting two
> signals. So better to just return here.

done

>> +
>> +	case ESR_ELx_ISS_OTHER_ST64BV:
>> +	case ESR_ELx_ISS_OTHER_LDST64B:
>> +	default:
>> +		break;
>> +	}
>> +
>> +	/* Treat all other "other" trapping instructions as illegal opcode */
>> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);
>
> Prior to this patch, we passed the esr_context to the user signal
> handler via bad_el0_sync(). You could pass esr as the last argument or
> just reuse bad_el0_sync().

Most other SIGILL injections don't pass esr even when it's available.
Do you know if that is intentional or we should changed others
as well?

>> diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
>> index 28d319e63d8f..7612bacdb018 100644
>> --- a/arch/arm64/tools/sysreg
>> +++ b/arch/arm64/tools/sysreg
>> @@ -3707,6 +3707,11 @@ Sysreg	TPIDR_EL1	3	0	13	0	4
>>  Field	63:0	ThreadID
>>  EndSysreg
>>  
>> +Sysreg	ACCDATA_EL1	3	0	13	0	5
>> +Res0	63:32
>> +Field	31:0	ACCDATA
>> +EndSysreg
>
> It makes sense to define this but I think we should remove the
> equivalent in asm/sysreg.h.

done.

Thanks a lot for the review!

     Arnd
