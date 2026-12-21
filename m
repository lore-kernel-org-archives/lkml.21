Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874648;
	b=N2lQHz7BaTB42ikjPOMeffcwGRbZOJdRuyyrVWVHfAYDKDXj4CJ7+TnuVMSFnoEr9EVQ
	 3i5w3NiLlClXkUVH66K2OCxGq41NQY1KbALOuW4F/WgeghLaNZvO668Um325Lu71F+95O
	 ti88DyfpEgs5NsXK9PXjiD69hxOUWusa+ayTTlyg133cNv94fFoT8N8aitj8BzUpac5OL
	 nXqVoAqPSLzBp8Za4+Z1mw1uh52Ln9RBPAwZFSGItt8V1e3t7DRv3KImPf3++XqlKu0Qx
	 1bCwzdPozNL0DXLGoDnc+xO2fINhz4QGkPbdc12b6YwUfTVxss9oyET5HMq4tMNqEog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
	b=2MARAv1mT7FZlM78e2Fw3503NcQPGUhwHNFD4TqbWsV8l6R04/AAgZ4vmW9P5QIsqru8
	 E04hmlThCuXLF3T+a2UAzXl/a6alw1+V0tZFqaMAF56CGvkVfzv51/h/ylm4xsJUpLVPo
	 BSTA/q2PFMLn1IMQ9gRqjcYyCMRItoXOdUiR10T/kLyntSX/nICZADg+gubB9w6Jcp9IO
	 xf6ryAMZzXOaOKbwa6LLwzMjTFJt6EWyccteVWpP/QmbhLa230CfLXSnbbljPYT4M+0/v
	 v3f+6dEDziFpU6AKuhZKHww0Y5477/dGCUx+yrMPYXfAhfQPq3RWfT/Bq1+5AL2kJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUHwkUiv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12DD60B2EAB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12DD60B2EAB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUHwkUiv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQeiI2418505
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=; b=dtfI+lmWY8ZL0cry
	Ghi0Q9htPsB3jnr0BhdLPoFjCjvae2OqwU/2ymFtzeQc/h7/GAPgUYfnDyX+htA1
	hEBFUAPSKHMcWg/QMrUvChN4UCCbaA2JKR2AMsbfDHKUBudlKM/zlUncAhb2fBva
	fxLkvFFpBwAFnKEXlCZ8bM/hYXvLu4fo9Nk1A5U4FiNfgwSbz2K37kWeMho7kFPP
	AfS/62xs5zaF9akLi1C7CJ6NHNb74xMVpTQnqhkb+wHzr5uMSEwDnLgjiPTswgeq
	mZftoEBT1MUNk2EsjabCx17JXx46ij6qCAg+FMwlck7zOe2W1vI7/yTuSApTNEjX
	ZgH34A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhsux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:37:26 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so2733885ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874645; x=1798479445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=RUHwkUivDOSIHLYgsD3Y1r7zhGnr/K+EU1Z+CJj9jwVdCHbsHmP4dsXf3FXehs25zr
         g7MMWiDeOlYIE02HfWi0Dk+idiZdHAsDNx8MYVa3lsDGkPOlfdaJ1gEx3kLnxcCTEeRe
         XdeoF9Z18yzoYxFadfhCo20tnZDMWOeQz+XhejR0D6Awj8cdnOWcEd9wIwH9RHAhArKG
         USM9ZLdUwL3cS+RT4JeihrWc1tldsVe/nhYblpfvJTgyG5/dIV5VeWu0yG6A0/j1+6Q9
         jhrFvTnZNE/iZtO45BzA1h37iT59Ff9m2AvR/1wigMl4ZhWXvnBDX7S4sQdavVtzMLbC
         p5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874645; x=1798479445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=y2XjvohMvig1CMnVaC2JGNWdkikT8QDWRCoN+YWiiJyEjd7YD2oGJalhGF7hjF1W4U
         tnzQxNiimuL1uHodUSffY+ugS51CebMxv6pZ0slSH0j+XNfTgld90sICk/ZTsuvPNZ6g
         OaqLAefB3+azA7Fg53e0Mg9d/Mkq7wgJxN6MKVAx8qcIJI0ntPY3nK3YPFtciJbZujdj
         7mHB9f9zN1iPb+ZH7tCic7R9tqCvV4CjAWqm5hO1iZERkdN4lWp2P2Dn9/Ryp8ExU5e4
         w8PmLlqhsIrSwidZcWvKGjqIU4/RjPHXCpTPWOVgs+elcKUcAgpbpDb1AFfDLp8NY2+T
         y7PQ==
X-Forwarded-Encrypted: i=1; AL+hErGl3VdTWYv9CdhU0EGR2in/4oRVYtCecWMxL7Fjk46eM/mTDDyutsiMD4JH7czAbAF03SvT6C8GTvpr/d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtLYpio1fSAQZ5glwNxuDmc/x47ssn99tv+ZWEd+8TgHQ6Errf
	QC01laaV/JbkTkQO5eqbea72h0zuyRT4e9NJy9Me58Y/IQXO8Dzxx/fVNJ2i/n2j2ofjpJOim90
	QSjVm4So+3XC5gbelDwPN08M4+narkBE7tWFa+vDVP3e8s+EVJwKnX2KxHHSKox/SvCc=
X-Gm-Gg: AZFdTZc7UBdkUgSr8WjjfPODRXkq+LjUJUAzqZyCQS9wfMDsFnxY9Auec6eMR2LXTJV
	f7qguAwsJjLLuf25JLzfU1CBLUshA6cGyjeW05ogGO/qxN641GgNyKwZuuthuIYWkACIWQf6PRX
	aTpvdMW/nb4OdubPsgVhgiDH65Dg0UMionvWvmkBKga4V7PXj6LNRZ/UAhNZ1C3g/eUGHfvVt5a
	ef0tKqWSLWP7592C9+zAa9dnkVh9Wf6zqwXTiZr8X20GR9stn9DKNGUg3D7rvkrk4azt/lMsJsc
	ZmVTBe5OT7drju1m03I8CJX4Df67udBIEOjMnmWNeXB9gZa5e88eWvEVuMoR47Fvf3xbRcpmV9J
	lgnIMtorYbReCTq22xXBxuAzn5mhnrCn5RWg3OHGRkcelhvYcIkr+hsZnoQ3xaR3aSzCMjoNgMP
	vXqdbt1gTbjSub
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3692045ad.22.1797874645532;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3691825ad.22.1797874645000;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
Received: from [192.168.0.3] ([183.83.139.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm51208925ad.0.2026.12.21.09.37.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:37:24 -0800 (PST)
Message-ID: <d49db4c4-3de8-4ab4-9f8e-cdca61fba1e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:07:18 +0530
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
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
 <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2963d6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=aiMV9DSWfJWmi0JvkpZIlw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VeEq6VHES1BVyvH2O-YA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: ThKgBsvimrvOztDb_y70ax6IY6R9v5BC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX6M62eG4IseFG
 MKfXYeQy5VNrQiFwz7ii98BsJNgd+Z65V6Yib+fF1EyaW9FW5V1OCH6bn8YQa10ZY2EDYi2QaCo
 BqTlMpY//iVWmcGrRG24N6BM7fpoYM/cjmpolozC9wPDIV0RLtwgbhcOkyjf6hhT1vwTWZbifX4
 bQUg8wYJKi87p9lbF4cPYtqsPLf5dSerFO0kEE7/TgI6xjxgyimaKZ+3A6xNiMnoQn2A2lc/qEw
 8vvuLwVrD/U5Vpc+mG+d8MZ6FAhhMaoOL4j76sDmY/ss7vFcKhpy7kih2L/pTx18dkGxJePBrhk
 BC1xYrSewHKPph0/eqJP3iCEzmp3iFMICSm3m5EyTFdCtjB+cl40JpahZC4ltfZ/D5FPNyr5ZZO
 AHYywH3fd7wL8gHm1pBBxX+fmLDeTVBTFujt6a3NTG0XXcXz2l4GAKlWmqfk6iJUkEtl9jzXcZx
 D8gseeBpaNVUBl+1tCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXxI/B03y0SVoc
 aD4+vvqievW77ck6FQA6KZ/UBxOZd5mPWHRIWEWCRo0gisOJ4eo16LmtTVmBBpPsjL0DaEonsuD
 e+U7miQdU/zOGgJpOLuZ/De9olZhLxk=
X-Proofpoint-GUID: ThKgBsvimrvOztDb_y70ax6IY6R9v5BC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

On 21-12-2026 21:11, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
>> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
>> a non-secure SPI channel from the kernel. Arm's Base Boot Security
>> Requirements (BBSR) v1.4 require that access to go through TrustZone
>> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
>> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
>> Execution Environment (QTEE), which talks to the dTPM (or implements an
>> fTPM) on the kernel's behalf.
>>
>> This series adds a kernel driver for that TA, built on the QCOMTEE
>> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
>> QTEE services.
>>
>> This patch series functionally depends on below(first 5 changes specially)
>> for qtee service discovery.
>> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Please mention, does it work with the standard WP firmware? Would it
> work on the COTS Glymur laptops?
This series is based on qcomtee mink-ipc based communication and not for
COTS glymur laptops(which is qseecom based). This is something I am
going to work and will post series by end of next month probably.
I think we had offline discussion also on this and to support TPM on
COTS glymur is in my radar :)

-- 
Regards
Kuldeep

