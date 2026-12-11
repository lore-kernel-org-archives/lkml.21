Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973357;
	b=gg1mj8sPZOeEYuooTLrVp35VSUQkm4DAe/iGOB9LAXQ9JoR0RIKADMwMJEJS8pQ5dq0W
	 DvCMk+q834X7xsi0OPy9IjIpuTuL5tLD6ZMN2Y4xzoAd1cPLzucIxndlGdUMoslQWawzE
	 6EU14zYbzj0z9nYwzep+6VrxI9QXhXJxm1a5RtWmY3h7sDuB8ovoqTuqLCo9f5es3vdk3
	 ElcIOWV5kfp4wTmiGvOYKuvE3snIvwxsWYX/PlyHa6QKqm8nSH7spEMPTg+FR0qrnuzCT
	 bN9GYEHV0DrTdgwUbnRiMAlRten9rntakNXAh454L4ZZ0tOT3Sa8bpWb+Mw9+mjGqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mvXNcbc474MC+2lMcUdFwKEVmnwIjf6hYlWj1F+Y4j4=;
	b=w/qTnd9rJccIgHMc17ofzdnnMlkKXi7rZjYlZCyWRRduA2NisqZ0K/KF8LH5fVjeFgZb
	 jTnqiJIxAo7LkX+gB+g9eKtfZK76u97rXSYw6B1Hb2BdcE9Fzh19uxyvprJHiXsQoprWe
	 q8Wq2E8nJK0h4Iv6coHtf8fewK89B7S0B8kpDrS2VymhzdyDJLKSW2lGI4nJJx+wmjRvF
	 2MA6qSMAXhWWnRKAFzB9aIH4e/KBZ4DEaE3KU2HP7vGqBQyBeMasZwSyxACN7PBQTkyaS
	 Y7clA8PBZkGfOesM155SotDgK4AKylxJC/b025XAHJM23ssbyQOnoR1Ih85I5+TxNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HWJeEjf4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C84606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HWJeEjf4
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB50Ncm460524;
	Fri, 11 Dec 2026 07:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=mvXNcb
	c474MC+2lMcUdFwKEVmnwIjf6hYlWj1F+Y4j4=; b=HWJeEjf4XM3OTfN5n3r8OK
	DMEPeTgAnFuMne/MPpO4rTvdGVsanadAoSZTgbvyMV0/JikfL+TikuMe124ARqBl
	0tlBcxxEvXdaSZJmq27yKG11qUAmeawdxL8sQ+2DjGp4NIccTNrmthjWBmLbVv88
	vdMAHrTTxXTwzNGN+UMggCCgB+SZACzQ4G/ffaxNhI8Kch3qc8sEbVdgFt3HVlpq
	VxDdfPFuDTivzzMG3CCWy2qBQ8FpQQwAH/1pZAT7p3TQuj8L7XqS2nODkELJ/WLf
	M7wtM/5od6LaUPg3YU2WtKPYfnqU5lZ/BrSJFLbWKeXB2Qoza+Sptt9mbA5kcQLg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qt83h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 07:15:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB54EUp1443718;
	Fri, 11 Dec 2026 07:15:36 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj4ku2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 07:15:36 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BB7FYBi48759156
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 07:15:34 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C9732004B;
	Fri, 11 Dec 2026 07:15:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57A2220040;
	Fri, 11 Dec 2026 07:15:32 +0000 (GMT)
Received: from [9.39.29.254] (unknown [9.39.29.254])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 07:15:32 +0000 (GMT)
Message-ID: <ed1f776b-dbb4-4c72-bd8b-152329e4d8d5@linux.ibm.com>
Date: Fri, 11 Dec 2026 12:45:31 +0530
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
Subject: Re: [PATCH] powerpc/math-emu: cleanup dead udivmodti4.c
To: Julian Braha <julianbraha@gmail.com>, maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org
References: <20261210135429.575497-1-julianbraha@gmail.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261210135429.575497-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: inkBBQ4K9tPxlG7fz4Tc3AtGbBNYWfha
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX8OnAVuGyik0M
 nrK7H6Z0YA5/5DASjw+qXfKOwsbZljltHLUcYfXk7lhsGCo5EiPoB0KrUCchOp2Yn1cbrZm3oyL
 tnPMeNTVmFIfQXUG23n5HFieBOdKhz4XdY2sRjZ7O/MhdJScS2XPOiGTABGmbWyJeqI40W++Lqd
 3mqIkIXvS92XwrWPDlQXY8Lpm3tdicAQ7C16ta+MGATct4qtog0ct9OPMNk+J+NINm/X35LsbOI
 sRQtDEqerhznmDleMua9Hsf0gY92ayF4y76q+XFtQLEbzOi8rXjdeJ+mBGnG99nDEs8M2ZahZUO
 sd4h8yM8Av4Ztf3Fwd+d97j9aev/A/Y38sEQt6Y6AftvyGPmbehz0Mx9xr1/ATHT+yHxGCc0+20
 wyhKiqlYOtbTBUewHEl4ULMU4zjTAbZURd+F4dskId80dPoRO5LBG254y7j6qiZ9Hq2hd0VPRJU
 ZXtcr1fT0y0dxehsIhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX93V+/eDSP8vD
 H4YEn/8FAJHPTPzzY+ytISsDFV6yBOV5xZYQtpvGt8vEMAEM+lrx/6qVe1arMrvFbKJtRFtCaKr
 4bidPpeMwuykK3dmot64Ft5RJfaI3/0=
X-Proofpoint-GUID: cyCMrOoG7VtRrCAMVyYVmOZ02uRzgjAW
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1ba319 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=mSIksKeOFh4yjVYV9_gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110027



On 12/10/26 7:24 PM, Julian Braha wrote:
> udivmodti4.c has been dead code since:
> commit d2b194ed8208 ("powerpc/math-emu: Use kernel generic math-emu code")
> 
> That commit removed the only caller of _fp_udivmodti4(), which was in
> arch/powerpc/math-emu/op-2.h.
> 
> Without any Makefile or includes for this file, it is completely dead.
> Let's remove it.
> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>

I was planning to comment the same on your other thread.
Yes. this looks to be dead code.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

> ---
>   arch/powerpc/math-emu/udivmodti4.c | 192 -----------------------------
>   1 file changed, 192 deletions(-)
>   delete mode 100644 arch/powerpc/math-emu/udivmodti4.c
> 
> diff --git a/arch/powerpc/math-emu/udivmodti4.c b/arch/powerpc/math-emu/udivmodti4.c
> deleted file mode 100644
> index 1e52633dcbb7..000000000000
> --- a/arch/powerpc/math-emu/udivmodti4.c
> +++ /dev/null
> @@ -1,192 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -/* This has so very few changes over libgcc2's __udivmoddi4 it isn't funny.  */
> -
> -#include <math-emu/soft-fp.h>
> -
> -#undef count_leading_zeros
> -#define count_leading_zeros  __FP_CLZ
> -
> -void
> -_fp_udivmodti4(_FP_W_TYPE q[2], _FP_W_TYPE r[2],
> -	       _FP_W_TYPE n1, _FP_W_TYPE n0,
> -	       _FP_W_TYPE d1, _FP_W_TYPE d0)
> -{
> -  _FP_W_TYPE q0, q1, r0, r1;
> -  _FP_I_TYPE b, bm;
> -
> -  if (d1 == 0)
> -    {
> -#if !UDIV_NEEDS_NORMALIZATION
> -      if (d0 > n1)
> -	{
> -	  /* 0q = nn / 0D */
> -
> -	  udiv_qrnnd (q0, n0, n1, n0, d0);
> -	  q1 = 0;
> -
> -	  /* Remainder in n0.  */
> -	}
> -      else
> -	{
> -	  /* qq = NN / 0d */
> -
> -	  if (d0 == 0)
> -	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
> -
> -	  udiv_qrnnd (q1, n1, 0, n1, d0);
> -	  udiv_qrnnd (q0, n0, n1, n0, d0);
> -
> -	  /* Remainder in n0.  */
> -	}
> -
> -      r0 = n0;
> -      r1 = 0;
> -
> -#else /* UDIV_NEEDS_NORMALIZATION */
> -
> -      if (d0 > n1)
> -	{
> -	  /* 0q = nn / 0D */
> -
> -	  count_leading_zeros (bm, d0);
> -
> -	  if (bm != 0)
> -	    {
> -	      /* Normalize, i.e. make the most significant bit of the
> -		 denominator set.  */
> -
> -	      d0 = d0 << bm;
> -	      n1 = (n1 << bm) | (n0 >> (_FP_W_TYPE_SIZE - bm));
> -	      n0 = n0 << bm;
> -	    }
> -
> -	  udiv_qrnnd (q0, n0, n1, n0, d0);
> -	  q1 = 0;
> -
> -	  /* Remainder in n0 >> bm.  */
> -	}
> -      else
> -	{
> -	  /* qq = NN / 0d */
> -
> -	  if (d0 == 0)
> -	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
> -
> -	  count_leading_zeros (bm, d0);
> -
> -	  if (bm == 0)
> -	    {
> -	      /* From (n1 >= d0) /\ (the most significant bit of d0 is set),
> -		 conclude (the most significant bit of n1 is set) /\ (the
> -		 leading quotient digit q1 = 1).
> -
> -		 This special case is necessary, not an optimization.
> -		 (Shifts counts of SI_TYPE_SIZE are undefined.)  */
> -
> -	      n1 -= d0;
> -	      q1 = 1;
> -	    }
> -	  else
> -	    {
> -	      _FP_W_TYPE n2;
> -
> -	      /* Normalize.  */
> -
> -	      b = _FP_W_TYPE_SIZE - bm;
> -
> -	      d0 = d0 << bm;
> -	      n2 = n1 >> b;
> -	      n1 = (n1 << bm) | (n0 >> b);
> -	      n0 = n0 << bm;
> -
> -	      udiv_qrnnd (q1, n1, n2, n1, d0);
> -	    }
> -
> -	  /* n1 != d0...  */
> -
> -	  udiv_qrnnd (q0, n0, n1, n0, d0);
> -
> -	  /* Remainder in n0 >> bm.  */
> -	}
> -
> -      r0 = n0 >> bm;
> -      r1 = 0;
> -#endif /* UDIV_NEEDS_NORMALIZATION */
> -    }
> -  else
> -    {
> -      if (d1 > n1)
> -	{
> -	  /* 00 = nn / DD */
> -
> -	  q0 = 0;
> -	  q1 = 0;
> -
> -	  /* Remainder in n1n0.  */
> -	  r0 = n0;
> -	  r1 = n1;
> -	}
> -      else
> -	{
> -	  /* 0q = NN / dd */
> -
> -	  count_leading_zeros (bm, d1);
> -	  if (bm == 0)
> -	    {
> -	      /* From (n1 >= d1) /\ (the most significant bit of d1 is set),
> -		 conclude (the most significant bit of n1 is set) /\ (the
> -		 quotient digit q0 = 0 or 1).
> -
> -		 This special case is necessary, not an optimization.  */
> -
> -	      /* The condition on the next line takes advantage of that
> -		 n1 >= d1 (true due to program flow).  */
> -	      if (n1 > d1 || n0 >= d0)
> -		{
> -		  q0 = 1;
> -		  sub_ddmmss (n1, n0, n1, n0, d1, d0);
> -		}
> -	      else
> -		q0 = 0;
> -
> -	      q1 = 0;
> -
> -	      r0 = n0;
> -	      r1 = n1;
> -	    }
> -	  else
> -	    {
> -	      _FP_W_TYPE m1, m0, n2;
> -
> -	      /* Normalize.  */
> -
> -	      b = _FP_W_TYPE_SIZE - bm;
> -
> -	      d1 = (d1 << bm) | (d0 >> b);
> -	      d0 = d0 << bm;
> -	      n2 = n1 >> b;
> -	      n1 = (n1 << bm) | (n0 >> b);
> -	      n0 = n0 << bm;
> -
> -	      udiv_qrnnd (q0, n1, n2, n1, d1);
> -	      umul_ppmm (m1, m0, q0, d0);
> -
> -	      if (m1 > n1 || (m1 == n1 && m0 > n0))
> -		{
> -		  q0--;
> -		  sub_ddmmss (m1, m0, m1, m0, d1, d0);
> -		}
> -
> -	      q1 = 0;
> -
> -	      /* Remainder in (n1n0 - m1m0) >> bm.  */
> -	      sub_ddmmss (n1, n0, n1, n0, m1, m0);
> -	      r0 = (n1 << b) | (n0 >> bm);
> -	      r1 = n1 >> bm;
> -	    }
> -	}
> -    }
> -
> -  q[0] = q0; q[1] = q1;
> -  r[0] = r0, r[1] = r1;
> -}

