Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.94.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538317;
	b=3mStf08MBRwvhIQDVRDIJeoeRmrrXK1eR+zVt+Ac50d794WFgmBeRaq3QcQHU7bp1PEO
	 J3vFm1J5JSlKzfP4svUristzeV72grT9/Subs2TnIlt6EDjsDYY4LEa/DWVkUKDlqI0Fj
	 K2ODE5F4YWISemJNlsrMbT+52sInrrAt2nWZe8UU8l6dad8dMcjR48aSevxXr/qMTygF2
	 xgecfsnNNj7MZ1mke8eQf7nLmOJGHGNkfKDe6j+z4lhI4Lkm5VAmGktNLgNuoCn5Ro4ZA
	 gWHAwOe4x6gePPl53UDphvPFWfZmceHR7qCv2oTrVEpVKboz6WewKSayu7xkR/8BX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538317;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7O26xGZX5S/mNiO7+oYn2/bpAmZLAykxrtIwwUxKS1o=;
	b=k1MguiyTnn0gd/jShrUwh2lkCUSJ6SrtGgZ1jh6AL+/QMrstY1Jr2NwGGczaFVoVH8lc
	 DL4aeZSGfzelslCBDeiTWPf2dKxlCkGETLgIjPb3R86jhUcFiSxQR6AIdF4o6qbLqtnMf
	 U8pIznugZimHzRSFvNORhLFIAUHJ8Rp2Wwn4d5BX7GSXy3o4dbIFhyT/Eyw8/TV6YhqE3
	 Z7B50huJPxeZngjE3TCKkpJf1XyrdTzQhbxJQwVA6phliTd8i1rL4K6SvOkJRGrferSt0
	 o/KoRq9+BR/uK70A+x1EkKdeqEjSkLhEGPS6nbhHUeXZaS4Q01bYjd0R2IXWw2S6/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com.au;
	spf=pass smtp.mailfrom=yahoo.com.au;
	dkim=pass header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=NwwQNWhq;
	arc=none smtp.remote-ip=34.2.94.17
Received: from sonic.asd.mail.yahoo.com (sonic-asse2-0018.asd.mail.yahoo.com [34.2.94.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C32606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=NwwQNWhq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com.au; s=s2048; t=1796538314; bh=7O26xGZX5S/mNiO7+oYn2/bpAmZLAykxrtIwwUxKS1o=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=NwwQNWhqA74GOlH5bUhguJckW49cfoxBhFRnB5SMQ5/RnjC/XXz9WyucqrzC+df9UDW+s2bS8zqD7S5XdfO+9zcn2phKYs6dcDmbT5imjVYGZIIzlV8YN6j8N5EVOkft7HKknkT4+4MyDGGmaL3NBzRKyb7uuQ6+mmaAazvDp3DsE6IeAeZQsXwVVb2127kMSJIeFTrN+owv41AjXEhbNEQE2LjaxtFpAM+mawW9muMxm4P968bo9NpzqVrJ48Vcrzrpoq5GNsB+6QLF89b0hzMG41cR8zTbWfvB7fKSBpOjJiWAt4N3bG9LKJENaOyYYIXcgf0ZD4xWXm8JEBbkxg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796538314; bh=XrZDvpxL1IpkTFhGu1pJTg5vGmxAbNqDveC22NkeEq1=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=XyDvNaMZiRf8Qy/BRtkvGCBFdza6DUlvUYSFJUZr8TucKjo6ggtmFd9N4SSsDA8qztz4PY3A8dmVp2EKhFMJ4POfjWRrVHWHG2kqcML+P8ktFTNepRlU70xkhTdMKNt/N6rWEJgQ58YkRXSPGlptLW3Xqw/MuBchHi3dhl0IBK7QL4w0RTDJfaJac8+oYeUCr3G9FORmTuQTkj06GyNKHOaqhns3WKxp7zzJKAFvXb/MG1gzZXH6Y+zfGg6zh2CV6yYpqTiUX7b4ihvocy7D+7/5QSERrPkp4JzPbSeZRfsSbaIEWX5of+CAB/HWqX1k0dEaFB2Xhn+PbVtRyIVgGA==
X-YMail-OSG: _ReDwZAVM1lZz4TWfkSZTRYEJc4XOvP2AWjJtiVFjGUC6ghb9GgEX1e7Dr1Gtvg
 XGLk7QnbqKd_Kk7aXnKxlQ3YCmvi7Dsq2imLBy5sFnWhkU88TatFDNMPWObjMglBb5zfYh3WPAOY
 KovQDurIsYBpwsYRHuQY7mhecEUYsH9aTKIh_KEkgblAl4hEnSPCm9mRd1b5ZF.kLOqydVcl4fHC
 LzBWg3prqjh4sYUWzoon9ZMAR9bi01ye21D_ZQdgo36B7xscuUvjDU7I.fAEDfrT279dJ_9SFP.m
 PkizWysplzCdnLoVxZTMHPW44S1L5i0zjxSja.P_WMVUen5Dpxr.8wqqfVYSsmEiY3N16NEzFjYR
 cHCckIseSCg7W6xeLefvjOEx7YtriPxcnFWXerPsVAcaFE2YGWBuEZW4i7OSTE743qpak8mLXWvf
 I1AHSoFj0.lt.JPfkOK5xkNRFqChNeiY8cN7d8GIZ_l838iawzVXNOdb4Qgog_6jaLoAjKuN5Pi9
 oRlwAGompP5R8RqScuHXFZJNXVv1YZYFAFZIULaE9IJMpq4JsDvvOR6hdrRR_XhukUlwYpMPhmm_
 3ugDcI6Q3GVCpLbkbpTZPE9pl7Cd81s.LmRBZ3dx62bDeaVfwDUUbBqu_rVCnVTMrw.bzPYkEf.1
 rKfjQqeDdbdon0hdPziYESns2lR3RyYADSNluKsYEg99rrEbbdbYsHzlz55zB77QooPMT1DvZIY5
 _HNxHXl07.ThQWEjU2xczrVwIsZkS9J.HT_Q1rErjFbjFBZy0Pgq2IAtOXUX4W5aRM77fvHcPA1M
 T135I9ZnVI6wYB1OAe7gqIHYX87Mee6vZX.JdgLXHtH0_RIEu8dqhJ56zoJMyhwkLfmlJdc_EeVV
 1bmj0yujvoARKvW97hzT7LwAOUcWz7uppmovDL_vGszXjlhIhebjlsA1r1VafCA01cD5g5PXIYb8
 09i.6hn4PcXmB4nUak6.x6ULVCcL5UGKHFcK9vlELn8AR6apPBWKXp66aQon62jaMz7TSt44FGmf
 sDthzZbCWzNznADLQ950EfudhNyhd.4S7n6z1bLwckJmD0cfT2kZCskcodRHlGACfTIf0mJ2c7Ze
 Pv.8sMyJVdFuBgCsgN6Z6.jQ3nWJX_boDv0WqFg0nnRQO7zobSestaJhOsRvd2vb2i2EY_iRh1V0
 dk1Ya0Prtu_zjy9ewc8aSZLAsMz6DbmenFONi3olTIaPj_m5BpH8GIE2YqBd_f0us5WR8j9jKCX4
 UH79Y4NE5ichh6XPDuLG3I2IfKz6iC3oHPHBYJ8Vg.uYSPOzteNvGBI4XBtxazSLKaBOU3xHq3dx
 A_iWwLNPlKzTCWrA13AIc.Lc5PzCHcksaLD4WhVVC3wjlnyEOa.fQYMmLdGZZJS4ATGAEv9BY6Px
 6z75199qYtk25Ik38sONTRwtxst0FBN4Ow9jY6wvcL4PeEVVIkpFxDs4cVgCzEDZUTNJLb5kxvHi
 TeyoRcfM99YXUJjEawLW7iTlwcfwkXPTTihikPMRGsrSe5sbLKQ00G7cH7.QQi6Rqh0UUjncaOI1
 jnXzo.BosIWz0W8dIavq6ZFZD_c2X8xmA6Rqb8dECnDbfGnfQv9Z0Z5SFjn2YCwGPid3GlZSURs5
 MwOsa3XUa_ZJdzi08qimjfuey11PjRRC4zxMKQnf0o9FnMf8nfoSHVxYDB87TNgzKb2Xfet6VN24
 5pM_HX6gBdtlJdxG3k1h8Ih_faoeiTrB3xWyhAmsCqT0MOsvixpLWT5zikqSkh8NDfyfyHc6VVdi
 VgEUiP20s50YUlDyR7TcnDyiYIt3KTAJxbameLZSZCDr7WSPM7PuD75q8tWz1DXuS8fywufQTHqk
 LpEa.s14gjvU0bgYaxR6Gm_JcO_4eq.ibGWmlEXiOquSM6hfHPWfstCG.u.KCIc_ft_ngnHzrX4e
 ENMYYNZ88sGY3BhHhsAtuEUdlyPbdClI.YSR4hANhhb4LbplpnHCHqxf5SKS6TFuCp5u6HKPqfi8
 Gu.mV.6AwfOM84cc_GGNrrxCN2OZh
X-Sonic-MF: <hypexed@yahoo.com.au>
X-Sonic-ID: 20d7978f-0811-4e35-b3f4-e41ca9ecd205
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-asse2-prod-sonicconsumer-svc-106 with HTTP; Sun, 6 Dec 2026 06:25:14 +0000
Received: from dip69.lsn.gq1.yahoo.com ([67.195.161.78])
          by hello (SMTP) with SMTP ID 8a1fabb885c070929eb3daa7cc836840;
          Sun, 06 Dec 2026 06:25:12 +0000 (UTC)
Message-ID: <2abc8e2a-66ad-42ba-8dd5-cf82138b620e@yahoo.com.au>
Date: Sun, 6 Dec 2026 17:25:03 +1100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PREEMPT] Kernel panic - not syncing: stack-protector: Kernel
 stack is corrupted
To: Christian Zigotzky <chzigotzky@xenosoft.de>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
 Narayana Murty N <nnmlinux@linux.ibm.com>, maddy@linux.ibm.com,
 linuxppc-dev@lists.ozlabs.org, mpe@ellerman.id.au, npiggin@gmail.com,
 christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
 msuchanek@suse.de, harshpb@linux.ibm.com, gautam@linux.ibm.com,
 amachhiw@linux.ibm.com, venkat88@linux.ibm.com,
 "R.T.Dickinson" <rtd2@xtra.co.nz>, mad skateman <madskateman@gmail.com>,
 Christian Zigotzky <info@xenosoft.de>
References: <c485c31c-1330-4be2-bb95-447cefa82c1e@linux.ibm.com>
 <4FED0F6E-890F-4482-99F3-39D7520C48FE@xenosoft.de>
 <00f8e9aa-c3ec-1911-d81f-291d3c6ae8f0@xenosoft.de>
 <fb22e9be-3d8d-4849-b191-d004f9b6c457@linux.ibm.com>
 <c7636032-b541-4ae9-b3b6-e3bf6fcec143@xenosoft.de>
Content-Language: en-US
From: Damien Stewart <hypexed@yahoo.com.au>
In-Reply-To: <c7636032-b541-4ae9-b3b6-e3bf6fcec143@xenosoft.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo

On 25/11/26 3:28 pm, Christian Zigotzky wrote:
>
> It is very difficult to figure out what the issue is because it occurs 
> sporadically.
>
> Cheers,
> Christian 


So after reading info I've found I'm sure it's due to the same issue 
that has plagued PPC64 before. I've examined ASM code and found the 
compiler is caching register r13 into r10 in the 7.3.0 kernel build 
which I found corrupted the canary. So it's reading off a stale PACA 
pointer, yes, that old canard again.

The cause looks to be no static TLS register on PPC64 so the volatile 
PACA is used instead. The problem being the compiler doesn't seem to be 
aware the PACA is volatile so any preemptive move switching a task can 
change it. In that case I wonder if the current PACA should contain an 
extra pointer that is always guaranteed to hold current task context for 
that CPU.


So GCC version 9.4.0 and GCC version 10.4.0 are known to cause it in 
compiled code. The bug is rather annoying as the source code looks fine 
but machine code generated by certain compilers producing unstable code. 
The GCC option "-mstack-protector-guard-reg=r13" should solve it. Which 
option CONFIG_STACKPROTECTOR should enable. But, only for later 
compilers. If an earlier compiler must be used, to circumvent any other 
build or code issues, then a clean patch to tell the compiler r13 is 
volatile looks like one solution.

-- 
My regards,

Damien Stewart.

