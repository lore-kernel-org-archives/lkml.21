Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508781;
	b=1c5kORkReAU/zA4jaPnFS4GB/ZnV7ngxJezaUrXlCz0ekVk310MzaR+rNAaMYJImfgeL
	 ry8uDUmIoQyyJcZv4tMVn5K2hKDJl9gZkjyK6EGa9prWFkd3s+oc95mabat9j8phKkdfi
	 ENpvyzyN8W5zE2ZInsWDfOezCLUsmiBphn8uoU8A9Ov/SC6EQamLPTSlD/B4JJa2npab6
	 pymvoR0WEJJzUm++p9DrvjWiM6F6lmmUOLxdx28MJcT0+gxaght1pe0M1A0D6jSx/AnRE
	 6QokijKn3X+cfXoqrHqw9ERGdCOFgPpTrRhcQ9ko0D1oAt+f/He5rd0bxKr4+Y2Z50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
	b=RHkoHuH5gq5Is0av4sKJFnqBGbOwzA2rKkrLF98XvdcWQOgkv4BlrRkz4FPY0mtb46Ut
	 zW3jp9QAgRWJEWrw0EW2D0rNe/sEBj1skz05SExFAJW3AesJ1rZgJ2zAzjNhNJ0js1ujZ
	 ILUi1yMfqIxMISIVN9dYLykmHhvNj9QtywvIXaiOrtPTRX/FtwIv/HhGD0PGYNGN5qKPS
	 E4Yd2IUfh6vVRS1j94yIS14WRQEHOKE+yEfodLB6WM8G0xaH/AyWONlhHThoUjo4Sikcd
	 YrEuhRgO04c56JodKqj2aHso5g/XTpMYErl6HujMQOAmdc6CPysNhpT16xPpwbusYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B24TgOAB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMiZ5SDa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C3606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657C3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B24TgOAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMiZ5SDa
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0Dfk42281406
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=; b=B2
	4TgOABrnWSpEIc9Vf3OVW48Lu4s8A69mQJX2bhCEnnkj01QVmZBmNurE2zUt4Oln
	A5YgtljF0DdjSwwADfjVi3QfRggsQpNsi8y8PAN8em01KTZt36anPECvey4yQnze
	ptmbNsPGIHPnf+NwYRrKIEexZisEDnXPMaE/I+oDWVKVgcqGNGnRUzPbdpPNkLRu
	3yn86s8gcux5BLOpq28smSp8ncgHg19FG/wt6dVvheVvpb7OIWXD0hZ+y5HjHu8x
	IcVXEgVd0ROdeCaXKPyreXE7P45sIovQcHIXTu4/V4DHEWcTr1QF+ZqF9TMtfbBE
	1KDdN3s7UkNa91iR6gEg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rtnhm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:46:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so4827683b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798508779; x=1799113579; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=VMiZ5SDaFknT1VtfAbm443NRSAHxToxcXeXASw9Feu/sCgVsBzgQCHc2Pwszcg9/sq
         8NwzSDoCnvjp69tacGG//hjX929fmeRCxuQ1gOx5hiwmGN++glP+GCaJIJbppPWOD0zE
         JwYJF0+HjBYMK+eZkAl1LGNQnVRpZNRgumEiqji/ep7J+OyOIPUXrdO+FW/rbLRobDmN
         XYvHi7rHtev5WohuuSPayPqxa8BPWoznEJssfyIKe/WeA5suVaRPmo1xuhzRM6GKnMRq
         AbBgaLOefECkjkAes444ISWDcEIojhArd3/tx9GL0SMGIPXjHqaRSpYT8wE5rJocW3/R
         OCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508779; x=1799113579;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=DQ6VrvggTANGZDSOFTWHg2zuEe3lMRexvVHenVtnXJ966UuV2AbBDYG24axe3jMB2Q
         6FaDvS6DfuUr8RcPIXjIBjl4y6kgNeXYdP4pBErvfGs5wObpE3lMIZih1fT8Ow/yTy9p
         EQywliIWUC81G5v1U2NRk5u8LsBZXIWxKTldQTbj1FKJmOXqGxCN7REVvpA5EfBCGFD+
         /AzFJu9L6ArF8ueMUzLLqENPjOZPfQWVHnzxC3B6VUvq7e1kd60arMTu1AM7aKWiNYYM
         ZRkqjAqRCAM3CeQaDHkHDeXOeNKQ+WNzz6nsgZC0y3eghXj3Hi6znDGmlt5mcZL36OSq
         44Mg==
X-Forwarded-Encrypted: i=1; AL+hErFwKtEU7r59+hV6EYJLjWPK+h+38iFnGg5QFxpkTHWlhcjmiejkY2JG++ytOGKDyXiqX0Gle7xnAWoBysw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoyOzf24FKscO41ySzdYCe3biCM8K6drR9S5IdEJh1Q1lqEMHO
	jgD7eSFl+pJi7bEnL9Gt4AVNdmm+ueObBqEG/CrnUP8xq1rdDUZDPaNUh1TSt5H/WW5jNHV1ngi
	SbTm2KC4QExF2mG4Mpz8bA2N+sV6kSdfX1q6L4m2FUT3Fejqar/o7XGCW6D/PLRzIEd0=
X-Gm-Gg: AZFdTZeOBbwplbl2CsG7U4UOSobnZjPz+UG/VLfet1O/vpOOK9N2pCYyEetONzk1sYt
	0NexnLClywS3kTfZAYcutb7+s+HiMiy+XvZgCvswzwp0/2ulvzhkac8UJlN/rdX8jdXowmkxN3h
	AgrU76+Uf4H6ad7/R56sHXqOhqHr5e/tIcqW9MkyGW19iFP4wuCmv36Ho0b89i7XjMWxyoWKR1J
	UYjWbAw39eaRvOEna8KkYFPVlhz7sU0Q9vMTkqlfRRvXD0QyP+LBL23aBtL8/Jwp4Ty/wcnX2dV
	q7knzzP/TSrQSrNIbc/fB67JZx/amJoDZPMySuzVFXTe93u3+CT/tYX6Pow/3YZ6B4OqxzBv/F6
	ADojtgO3mCySw1/Sbagbna8tysnfwTg8YrPV6vDsOU0rWXg==
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363151b3a.58.1798508779003;
        Mon, 28 Dec 2026 17:46:19 -0800 (PST)
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363143b3a.58.1798508778425;
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm21333167b3a.39.2026.12.28.17.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Message-ID: <6b3310ea.9ac388cc.261f76.186b@mx.google.com>
Date: Mon, 28 Dec 2026 17:46:18 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel
 combinations by opt-in
In-Reply-To: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
References: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfXxm7kx3hPPDEg
 hV8WoALNLrOoxykLlLrErgLCU4JSx7ZBdYmQcQK1w3BUr6oRgGG93B7wcTuQ98XSpaOzLwk6iT+
 XZPox/2qE/uh+E/dGUKUO+Caf3vD7aXt+n4TXGIIp+0meeVBW+IHiDHe3rddclL+mEvy6P+7Ux6
 /TKgKYaiOCgsHQ51wvbhN3VOMqTondZsrUWSO0ovo3OEEi1Y+hKZoj4lsgCEQ3qwrt4SmkpdgWW
 pHf6qEOZgmDM67PUU6TXhAxjP74dx7gDznIDW0BGrsuUGP4a/Ho/QXQ6MN3ovBUvezd+yAV6/1S
 fW/HbgSOWXcWHbtDRbzuydpD7idO5AGffgbkJfVNmpzUOk2XKLHVR0M+k3Eukt+3vs+nIw+bK76
 5DCzPJKSJ/97ab/PeCjXFCjrHNx2HgVYOWGSIrWudN+64Wytbx1P8MEsHmeGQDYQCsScBEEQZ9r
 zAbRsRigdf7c0DhR/7Q==
X-Proofpoint-ORIG-GUID: xHZsG1GdnAq-in_8qzzAHChXQyDRyt6r
X-Proofpoint-GUID: xHZsG1GdnAq-in_8qzzAHChXQyDRyt6r
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b3310ec cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=stkexhm8AAAA:8
 a=qrpsFICr_B1s7nOvd5IA:9 a=OpyuDcXvxspvyRM73sMx:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfXzbZEhPADQ+gZ
 JH8u3rnLzM8f47O42K2XKLrO8j9mq7B+Vp4yJevF5gup7zpevD/2gmvA5ocQLv5DaLWdrnU8V70
 2UUvDNYwuekbET/znXxT7a6P7oZukew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290006
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


On 2026-12-28T10:15:52+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-23 at 15:03 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP).
>
> I don't understand how it *can* support this?
>
> I _think_ you probably want to tell a story here about multi-radio
> wiphy, or so, but ... then you need to have that story and also put it
> into the code.
>
> johannes
WCN6855 supports dual-band simultaneous (DBS) operation. ath11k enables DBS
through WMI (the control interface between the driver and firmware). The
driver manages both bands through a single firmware pdev rather than exposing
them as two separate radios to cfg80211. In DBS mode, the 2.4 GHz AP operates
without time-sharing the 5 GHz DFS channel.

