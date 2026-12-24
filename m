Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125332;
	b=jaIqIYVCQxneOnnjv+XDnk7kULRru/OWW8ohQADz5rc19LKAOEuTRFRG/eCgW8WKLs+m
	 0tce3gpLErpqJboesk1ACrp96anaIP5Wd2nd7bEz6ECpvE23zRs0IEyADDouRW20jcXdy
	 zLpbcQ5g+T9fEZOk9d6K7VxW+6imxSXz9OM6cUQaCuqCtJdtIoDGUoujZYy+mP/8u2QjJ
	 ViVeGn8GxorIXtQ7kNbtZ3iY4KkA0e+pmXRwi/B5Vn4+ZMX1XHgY/BoZbQpy5aJcolBf1
	 LRDpFvXtEIYJJpNlTkSRDQ2kuP9Juelu9ZySS00GI3GQkDHRymFbRD9GLI39N1oQQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
	b=4qDfWev5FpFozU763aBGSE6GRKyW6K9rXox7Q6KGdfhxgqe91T/ccgnv1YXUSY/VWtE+
	 xNgIEdOqUua6EemyAEK8P84xjKBjLyH7Ac9SK/pV4q5CI3EQTB0Qc86/zwSqfGNDSS4Ut
	 JiZLW2hfU965Mbd4O5DlHX+X3D5dn+YbDnhX2K8bq6mbO6hz+yckABjRktJ0O1F1Eb7W2
	 AfmL2cVhJ+qo8cUd9o+SYXJkeSxF2nM4820+tjzmv0P4aQuqFpPY/+Ssb99qL2auATVjw
	 hc5IFwcPyBXTT4gxmfJtuKYl2WACknQe99io2+5N1oajQt0BYV8IyX2oKvF017o4oKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3F0606A339
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3F0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Mq4182030
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8VYWb8ucIydJyDXAWgYL0Oil
	w3qf9ovfcd+jmAZn9zM=; b=TH43x0CvIiNhKCGb2dyjkzdGlD/Eevaujh84f7yf
	l2Jj4fDukEyjhzBVF+HkSNH8y2NXpvzKzbfH6ccyGOxc/S82t+2Ir96cMeIhSPsA
	jfOM1b2/lIj14yGWpOlN8xdKkhsSB3ynv3DmgBh4WdCK/QExHDwfg+2B80nYE4cs
	U8xE5EEcobNIoQHJr2Fi5PzQAbux/Xg0oMR3UYI624DxBuTl2JdZxvn6IRhDi9Bc
	SSDKr0AV5a1qkzDRQ3euuN+c5f7S4AJRZEATT5A857GfI/11BN2+VSttZLolpjd3
	iZzRn4Zw6LFkMhLqo3eVwMqhv6t4SAWXWjmVf18q4WCWyA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vu16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3931444eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125331; x=1798730131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=FjPQjEXSx7tnWip1t6mponwVRe6MB4LF448JzzqgH0qXzX4FnFRLf15LvlXd/1wpH7
         cH/lubTUDS9QyhK7cS4QMPcy8CEE17xjhqi9+9BvfSQGYwbhtD8ybFPuuUu+fhorCFMr
         uic0kdwWRcevwru3u+SwiPZoZID0+DKmxLS9h2jK9bxJEIhXSVFQq3SRNtf6Qd54aUUY
         AW1tEg9GxUoR8ezE/0rBBGOvnznyUu5zWjl2+LUB1VwvHSyfvtXFpJfX9soXvmue+bnJ
         EOkI6l8AD8HEzLq329r4HfCJt3SdY6PQ7pL2v5LskzkYxGKrxUAj84aP7Q9YP7PCo0EJ
         50xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125331; x=1798730131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=2eIqeNGT7AdbBoTgOsbMWb+gFdafiRLP0zPKWTZIxw3JAFUZBowqNImMtpvJT9lsGi
         umizqn60/RazX9Q4/8kT3FP49+rhMvoeBIPfkY2fbEg5DRRvLIZGeo5YCYO9jP1nIOJb
         GnOmirEy/z+JfC22lVAZh8RIaLsex2eQv5IlvTrT+JzoacyVk+LAIXmNRphMad+3+COn
         pKDEmsMCL5fSW7lhqqV7WGrXGrkADMnF2ZVjUfK1Zm6Ipd0lmQ5qkY4YAt8PUjs0ClED
         6G2YS1a3OjHCdGYdakIypFGKwzhJJSkzFgv/TCnSPSRGRXYWKqphpdYtmY1iph3yVh7L
         nwMg==
X-Forwarded-Encrypted: i=1; AL+hErH7OoUaFBqX6vRAQrSR5uUW9UtCUQ/v5Qv902jBWqrrsOgx4C4XknFtCzJqldlJP/6+sA4T827rAg/6Rno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQopfxq1NbWgoCLTVRaYoP/x/BvjqIyeh5o19V3B3oHU5kwq6E
	q/jK+dIcc3/QNMl6zjpekpdzwH5OZmzaokl/x8T5EMetUq/Uy96kwA3CvR6o8Lhzrv1Ef/OajZg
	eds5fWT1Y17ANnzxiP5kXMnpjD9YsdQ8IOj1tImXxT8hmD3gfCfP36y6y/f0oRSbdfBI=
X-Gm-Gg: AZFdTZfZBp5Llv+KeekQoieD0L7dDvAZ3We6k5HV3pC2HMDkKMOE3QRCUmu7Gb0hsws
	sp+JE6pK5hOM8O9Lei/S2HETAWEDgqaefcqLFokdFivUAPESYwzfEry9rTaLXowmS6zpTVIu/kV
	K8oJ9yfaJ+tjloJew3clYcFoSX+m+X+26ttYI06PkYjsh90ShKtMhOtQ6q2HpUQTv54WL7Qhb+3
	EmFbi+PjZTaM/mpNuJZN+y18K3RuL1icZuW8kPPN1lp6eTZmp6GbkU2KP4FsPo8MMnzak0pD9Db
	d+dqrjxv00iOJimaWK2p1QE80xMgtf5hbNHUgtkuU3mpPErCyFvi9PXbVbhE10LD/ZDCoqqC4x2
	+zV0Wrl+pdmxv9Tp7M88QfbNU0ghAKBAQTkdEc8q07rlF3YuwdOkwVCPYnHZTBJrynIpk97CVW1
	mvWYMNoluY286u2SUbmSx82NPTiw==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974188eec.19.1798125330546;
        Thu, 24 Dec 2026 07:15:30 -0800 (PST)
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974144eec.19.1798125329988;
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49606239c88.13.2026.12.24.07.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Date: Thu, 24 Dec 2026 23:15:24 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay03DJaLf7jjoFGU@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX+4iCKGTqk6Ty
 1rmiTOtYJjuNg9ydyS1xCNhKoN+B3Lzh/6XoCbnq0phqqArCk8RKTd20h92MLCWhtJk1bQQzcYP
 TLC4cTkj9fH8SOjDYvi4MJLXZrvquqSNEZH/7QVfzw+LvyP64WOmC63Dlvk+Yw9zkEYh7HBB4OF
 PZHk2aCSuzb0jBeBPCeBtlNBi4ZqMpviAlWfPOGQgQFL6oTsRbZM6otb3I21eu0KssZthPKCHZg
 dNDcCNtzRc61eb05krFZuV6MAJiyssSWTHFNi16z1i4f9ex74OPjaDnlfBBDSP4AGMEIotoPfmB
 pnQdFDvSAQl11HKrgvKb7ncz1yY6Ve0MZLmRKFkeZSf70ebQYw11ts4nojS/foNq9LzWsa6/Wd5
 dkkDz+5FKNISTshs8cGdjXqe2O4eMTicAnqILET16ccAcWLxI7WogQ4wRTN2P9xrKay967TDfVt
 6qYEygSZzP/gKvs0Dkw==
X-Proofpoint-ORIG-GUID: hZSsCBRIn0q1IuG09wdsNEz-yqxHKIrc
X-Proofpoint-GUID: hZSsCBRIn0q1IuG09wdsNEz-yqxHKIrc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfXypZeJvxCWs75
 wCiR/HSyCuWqL+Sn9O39TBwK9zN9Ml1Nydyyb8roDJkKoZsVjzKDUg2ZBvMqpmMYRCDqIjA+7wE
 eim/+7i7lFLT1z/j6dej2Eil+hDMjU4=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d3713 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=CSsoJzI2LgSZYhioXTUA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240060

On Thu, Dec 24, 2026 at 01:17:15PM +0800, Shawn Guo wrote:
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.

0x40fc is a typo, and it should be 0x41fc. That said, 10M is also
supported. I will update in v2.

Shawn
