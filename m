Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064443;
	b=e4E0VQEX0XRpMsd1x/oz0NnyvixEhg7MYYKHoFQXmvJlxY1sQsdfGSgRnl3bkVVxjw+7
	 +DAjaBS6I0T70uOFWwElPVqO2Atr3afO8Hgf4uA19olHtGJPqAnVVCcAeRd3lX0IK5bMw
	 b179+COTWA5qjojtoIvwHmKHGlbzwuS+YtLpOVElPtLyDoVAt/ST328t6HerAEPUuSEUu
	 4D8yxQZaxfj3EaP5gL98/JBd8kXizmYio+o7Z1SwOH0nYIThn6F8T6fBPt8ZA2rL1qV1c
	 AlkeGsbmYaq/F2pznp3AM1gTWscCua3m9Vc7o+JOXhuH1wKRYLLg8NivByXljUL3/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
	b=J+7pwJMBvN++6QKmTpTp7W7albV6r2dDHnKCu6NDsT0TbF7QYZfEEs1p5UCQlSbI+Dey
	 efbD7PGxewuUOyGoBfwIizc+2RdXW85BZxQZbkd5y1L6emlfGqwj1/n4OfOanaUfOjBp1
	 r5znJYqlHcj/kA8sca6uDQ4qcgDhJ2Z5tB3L1t/+fIijDpwiKvB4eyKJ2cGymL91mfeah
	 mESjM4uNsNbEVxP3ss7IC6oyMGhngdWMHvUucGn/i1fCR4PDuEaSFcE+eb40NevpTxF28
	 Q4bebNgmz3EPHTj51UbKB3riAkq3wzBftA3YdI9J9ndQmr38cDArkLgaAqmyOW1hU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C72606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJMQ7i3635772
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NSUiYhNEcV/ntSTGbL5uSb/2
	KUU/jb24T4vT2K5FZMk=; b=EMpLlXfZKSsfiagauvJ3eWckvJckkrRW3yNzrw4w
	DrRUTKKQDvFKx/5hqfIIesBesC0/JVOw32438WLXcxlOi+iI5DToic4Ntmfmx+3d
	XWw190vzTrEdugBhMNzbIRRSd2uWW4ZaeqYN4qS31z2iBY0rTuO0qQEFgHa0yKLJ
	VUGUZhIq8UXc1hnPvkDtMHgTbSK4gGXFKQio9euCAe4iSaVJ4yEI+dSsKO5IBIO8
	BdPcStJ2i7FgddkHSSXYy/0G/+9JsMuJQFDOtO0CMmChh8JQIk3aKbtVmkg3p5mP
	/T+VLUkd1L4quQqz9ekiCMmGHbYBf+8SrMCFQtT1T81cEQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnhamw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:41 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3203727eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064441; x=1798669241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=bzSrIj7GKqxXEw3WZfTa2ApIas0WiLROG1PoI4rvqUidxiFa9XwidngF+gegmJb4nG
         NB6nTWYafqFmvu+hho6rnHn7LSyVHIspYe8PcoaxUDP23u59eKqfl8B8foBh4E4yEWLG
         FwxtcHu66puR4j0n63Iv3HnVplz6wwv6eCEcMHOI1zvAJYGR5AQhVujtzOlWIXgypRFU
         4oHX4CMkTd6wphn++B+I9vL5ESZ6q4MJBeARNcyQ3JoFjmQ+SJQjNC4kDT8cfnEJMwCd
         0RM77OxfbKk3DZ/tFthxnD5ydZW8YjvEkv2n6mMIkwh1L46hiTZryr2JmDmd1025yorj
         6b/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064441; x=1798669241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=YzJT/QIZqZppilTuiGH8UJ1eMi3Tx5itCCpcfMfidzZpE7teVUnHHIF7NfYL8CguR/
         nkVNJnifTRnfg3QXOpA5r/xTjrkzu0giq6HR+QBts9Uxxzo9rO4dutSLu7+ZrHGUjWhu
         Oc5cJG1XnvNTQgP8+MJQfPy0z1cUJucxNW/0RRrgCdcKxk0Cp9DldLLItKzEETHeO+NU
         zqtcjN/3aAnHHPh60Px2CJv/PnKI2uAbOiTwPat2Nyy+kyCRvZmLjzFaagpkv/19oopJ
         jHpUTQKxnjhldNfRjWGL05ceHs7xO7qt8DFk9B7mqiGZZEsNipAiJyvgX5pNrSBJJiFW
         4nPw==
X-Forwarded-Encrypted: i=1; AL+hErF7obPFhZ1BFYLu0Y8n8e5t8UO8Q9Art/uLtO+9HFgsfSIxk8bmee0l1tUEY1Y6VzOG4ifFFloO64erPng=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWBV+rprWVS0r/Ioq1do3UW/Tl2XJ+4pVT6MuyO84hTeDelyzH
	P7QZQT3aS1VDrM/AMWayBP7kr7OkUIU+/z+cmHRG1Pa60xzv7feiav//m/J+R2LhagB0cAIXCG4
	6T6x97rsOD0jIZUAHrFkpYDP0o+ZXpTOn9Aug8kdYf9Qr8UXIH3FaZSWK621vShzmVvg=
X-Gm-Gg: AZFdTZdsIi26YwuqwxEExr1yx+LAq6CmJsieas6dtQoASuBz2sxm4WqirFAGUFL4ow7
	Bi06cSV/arfDKTofZMEa1xz7Lo6fLWluyvt02x/j3u1UFe2x+OlipiuTGZsmrMP7OcOMW8DReXO
	B5RR0AE7Epx7KAFHODsxjQgIq8UguJVkcojqzy2iLV5vJr2gWsAkoqGsu3nUSqTVm8/LX2LacnZ
	nuvbaS3NFdrB2o8AnnPWCNJASrpoZS5iAZNLYggR7glNNFSq2Y3HWgOfP1Giwg/BxwB1QvTqXpJ
	Csc7jfHPrEcIeB8LOXlEvWdDSTQ2XG1pF1ARsGMSrOrl1356ah6wzqJZT6IkalwEPEQG1dPUnub
	envQMGh1iCs51OjyXjcs+lwYT+/cz/0qEn6isygTR/pAV0PWwfwsHze9vMC24kgj1gRNbCiVPJC
	lwO65K9eytneAvy9mYUwFObDmREr4CqG5fsw==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138286eec.2.1798064441196;
        Wed, 23 Dec 2026 14:20:41 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138239eec.2.1798064440531;
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm44400476c88.6.2026.12.23.14.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Date: Wed, 23 Dec 2026 14:20:37 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: ilpo.jarvinen@linux.intel.com, hansg@kernel.org, tony.luck@intel.com,
        ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org,
        linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
        bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
        hpa@zytor.com, rostedt@goodmis.org, mhiramat@kernel.org,
        mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
        peterz@infradead.org, sathyanarayanan.kuppuswamy@linux.intel.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v4 01/18] platform/x86/intel/ifs: Revert SBAF feature
Message-ID: <ayxJNTbwvHvV-D0n@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Proofpoint-GUID: Lv__ViITfTxQs3058pDHdVY9CTXXSji-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfX+xt/u081b87t
 deomVBR2CC9qIKxlizsZNaXoWPy/bMfQp6ihem4QHXrEninclK4iJDq5iYZR3i2EeOAJhhm9VCK
 39r28EF4MSrIERCrXlMbH+xNfTUD2sfIB/Po6bGFq0IB4dmgj5y3Q2ZIKKy3gToiwPZ/t8VrqOk
 tTxW0D2vTl7zc+VchCKj9280oJj/wd4nChTBJ1kgceWMwfq7lA4DN5NqSe4wJNQlq+OOYcj8Nhg
 NZGxS/zG10ingJ3x+uuk0WfpLFLewwDDe7/ldeQTm8F9r6fYTbPv24ye6y7SA2a2QF91VwpBGvS
 bq/o0PAVFMyBriEU1e2/f0uO4z4rlkOagnzbmt7vFpS7RB8s/2BmNpZw6Qkti7pO+eZWP/w8P8A
 UGUbu6jJ+8iY+Ym0NE6INYCCbtmMX4BMxD9WIPWX8Je1Tc290c52TLi9AMf+O8Frzg0A+uX6xEs
 7MESfY5p7MWbJJYOj6A==
X-Proofpoint-ORIG-GUID: Lv__ViITfTxQs3058pDHdVY9CTXXSji-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfXyggwiSHTxgee
 PGn2ECtMQ4Cds9oMmdduQQ7PNfmiwR8G6bm0ty5Yn8PrC55Ln0q5hQgHlwk/7dKNdJ8h+ZB7Bts
 7847qnn246zRqox8y7soLkXP/7fA/Oo=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2c4939 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=QyXUC8HyAAAA:8 a=siee76M4rwd90ZygA4MA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230086

On Tue, Dec 15, 2026 at 05:48:36PM -0700, Ehab Ababneh wrote:
> From: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> 

[snip]

>  
> -	if (ifs_meta->test_type != test->test_num) {
> -		dev_warn(dev, "Metadata test_type %d mismatches with device type\n",
> -			 ifs_meta->test_type);
> -		return ret;
> -	}
> -
>  	return 0;
>  }

This check also applies when loading a .scan image for
intel_ifs_0:test->test_num is IFS_TYPE_SAF(0). 

Is dropping the metadata type check for SAF intentional? 
