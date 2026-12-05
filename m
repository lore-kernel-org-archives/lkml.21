Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480366;
	b=lbpRFymrVB+bDxbdDSG1UqOWi81eZkje6dSc8oZ3oQfm173vbWsJ4zsJGI9Zv22ZMA/0
	 pFRIjkWDhNvLD65+9l+zJP+D7Pxp6B5qDkhN0rQ66v1+1xlUObjhsG0ruv0czOOlVC7CW
	 FI6GFUUK3ZybvhER/yKkoUviFNhz262oiOxZwZWoMxLZcvozTCiE1VZ+ImMc80/rsS97a
	 6bSlfD+0w6XP/q1HuM2XTkajA624ahIrosJH/8kSpiGp3RP/qCGJC9gRlxNc4ljbJa5b2
	 ZHkWtPNygMeVI8wDzRcDBTd2B5BuhrbnFM5snauDvMOyRv336teS5C+z/O/jobqWc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
	b=3OPLQ0Zp9igj79zKvCobEwaoq5BOxxFkLsJBI+gIRc+uUhgcC3NuY7YgI064mcI1NFC+
	 BBXPuwSaaDp/f96iPfndEUd1sw/V2CUvCPMbvvL0V/6G5NHEaYUxffmISZrWQIIbhy+Il
	 vaItQ3nQrZj9gfzF74EO2V/EWgiyJUe5NvWpSq+SUZrywbEzuiQnpBcY+9ydsvwldsQHF
	 tgkv9ND44lwPx2uAFlKydW4Esg8FfsYun2RQMAhPgrEmfek7hH+Eg9NxKuKBaIAGqVR4x
	 Pr9c5kcyvhsVCYB9pEf0cfJ2xAhyF0QiCTmi3R+kf6NsYyPN7oe3Upy6TKeX15vmBaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD9D606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD9D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D6Cjb3498342
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=htVV4c3f4El
	249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=; b=FA9O5w0KALv5+Taoh10wCKA1osW
	XctsWGfwVRiDhpgyRB6QZI/qvkgAUlD9Dv3W5nu5Gw+LMPx/dPIXsDi+6N6HLIdb
	16t3PYpCFlOeGReDH8hH/RC4wY7u3Mwl43wIaK0JQv2KopJkOGa5UKzEKBqUnbH9
	7f17bOuR1J43AbxAJyWBMBpzaKC+8Pf6rGck5sZXuqHtcFOuJGBzMO9Ijhx0bI2j
	uSmbTzykGEE2UM7cRTwXMXrL3j3TqpBNpEqPvYeW/kkwrBF8ICtCrPHrQoZpKFW6
	VjMayoDwPN67M+BRzoW/VaZYO5L/z3pLm7UQc/x+jAclgo4MkThrIGQuxOQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr13wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-677c2db10b1so2861226d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796480364; x=1797085164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=Bt2tqFwsBajdjxT6w7/2uUGtO2XNzwnzTIXF5jPx9XCZZslYMachxX7FlQ3OCuCfz8
         sI0tSKEtKVw+SEt4sS04p4tYSO1oVRg3zqjV1Yrka+tbsLpt/vvOJJHDfTzmx3s1KX7a
         jxFsmKW6en0rCQDt1uD8APpgROj3MTgPJ0iwpu1Tw2wKxTsXikIeZX1Vr7iHkgJVIfoP
         HooKITKpHdVbndPkIrfeVXxzBk5toBoIZI54GZFSKLF1Gt9SiDym8YOtjnGxWAPtm19Q
         MXcbbr/ynqX7PrfnY6hODfj+bR4x2Fge208lnRnij6UwS2H+ynFTNkOo9PIDhSgXYBmC
         re3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480364; x=1797085164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=hAZesI9MH+UusnZ013Qz0kQW0fD3T/u2YKapui97goG1Z0QKbw3XPo1NVkwlaHKf7e
         eZthVZ/UOkHXsoIgCCOjmRCj1K8GXPq1Nzedg6VR1sN+IPwbxfnt3LLX/KKODWqFi49x
         TZZLYoGf1GVmrRBAIrfUKzzbDuCFdpETZujQSJ6y6HZTJmycPmuzHXzL548fgG7Ykura
         U/YQb8Sqn0mJfU0uZLqvol8z/65eQUdOA4UfMnxoTqwL8QLnWByPTxdxpxZown6TYkjb
         t6tT/jPGFptU5hCasnoadE6nDq1cuWGuhiXlvy2xA77jNYGa+IcCMSu1b13WMBFhyGxC
         CMeA==
X-Forwarded-Encrypted: i=1; AL+hErGQKfo1MopIxaneBERAPLCUyejW4QmFd0ve1XCvnndhd65I7/a7idrFEuhDwreHrWojoGKe4e5BTQb4HNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJKhOXERF2c3lDI/xnBizP7MdT1eAcBTaXBKx2PtDLDaQkD9zb
	Jfw+Aj9d+O1b4JcyWpvAB78KhwxxY3nWlQNxk8F2oeOUx9SmWtV+1dNRD6goKNJ55vu+WXZwIQ5
	6MK9wfGm58iZHkBwQviLr751GsuZ+0JCGGLbSZWFTkNNVSogsu+u8r9ySCTXe24dOQwg=
X-Gm-Gg: AZFdTZfYFsKixPnUcMYnZYi9X9F0VQPvS0CFES2AkWi8o396zStZm+WOpx4KSs66ADc
	HhJsaYDJJw0gGLYVZc40D5MdXIRrM8jQEnDcMK5J4XD/Ivxbm00fAsWWRxcXZnQrZF0Rbj0sqSB
	KPyK0tdRIRUDNJNOXEl8u/k9jRO9v9CSCHopOV7kayk1lbOVRGBEbUOq3humxBezhDhQs/iC1ao
	hl7CQ8Do6uAURiHBbG7mgZOucUAXbK8jjU5Df1G/IG4nMBN27mnPxLjt5KsTqBDRACyqGtGSEhk
	MeDftRD25g8hwJIazToyihUrlWx61HI2ry/S6X+h+wUDmrN45cxkNp4YQspVv9d1HnzrHLx/JEz
	T4fWL6nOVTLW53MidYFV/HAci/lbAHvWNvMRj+PyMqS8YG13V5kO/7re5ZapwlxekNBTrVJ03WC
	VdDpY4/7XbihBWJq5Pm4aN3rmLreT0VuSwOQ==
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198975d50.94.1796480363956;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198966d50.94.1796480363504;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2278121d50.19.2026.12.05.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:19:22 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Hans Verkuil <hverkuil@kernel.org>, Dan Carpenter <error27@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 09:19:20 -0500
Message-ID: <20261205141920.2626417-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: SUAYlQ6xpHpEa3i0_tyO5DTrtNhp1U41
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b141d6c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EPkoLpHGQP8tqR419VkA:9 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfX6b9uGno3ywi0
 BQortGpDCU7wm0GxygnLif2tJ6507EDH9C0HBFxpcbuvSr6PezRrw33zDo4eNq5Z7hZHt693k8+
 6MkfNrq79v6hdc07paDvFJp3qf3fK4/zo639L6tD+SEtJaKPm7NNZG62D4y9dUQOXWEkugDfyHz
 KM/ZOaB4IJ9MrV0JfIoC/XcC8KTXisFfOJnj6dF76KkP8cSix4zlsc1lN7OtyyUBtTKmjoitpa9
 la/P/jarrgejQL6T9k7R4eonitfEEYtVnaeCi80ankp+snINWoyRN45YOMl3K93/LwLAD+mNWZd
 F47ocGsQ7fsuP+fsr11luzxQT+XXRA+V9/AwWYCJF5fSykNJ4HOA6pPvuxFQU5LgXa/C0msV7vq
 S2JACH9GnOsKxWY5Okb85YD+G+YRWUq8bScp1dJKllef1sGQuJuDzdLK+S4BHkIBDXmv8b15Jx3
 TcKb/MISZv/u2LyKLIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfX5MK8yRYRgoEw
 rGy95wZWfIDD6XmH8Pw6mYLP2B9a3NQxWR5tB1NT+YrT5OFx9XaYyhNbI+AebgCSyC0FohzKGQ8
 OW28KdpldkDrQqvIsRXJb6QQDfjSI2E=
X-Proofpoint-GUID: SUAYlQ6xpHpEa3i0_tyO5DTrtNhp1U41
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050056

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # qcs615-ride
