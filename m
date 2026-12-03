Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286893;
	b=pe2FtOSS4GaTAXevqMrmWRcwGdOhiQf1UM0F85kNc/f+ysyWr8GC/ptcIKLaDhFPlqga
	 8uQBX/JNAQ41CYVHtdYfsjSa392vs86/iIdXSlZ78lPdcECfrNfx5xTZerJrpc/lYmsOA
	 rcxZf+LjxawFgHdYzIFby2LLNjSLOUsDq1+iOpHnnvnZD1mirv3adCx4/bZV+KlYDLNO6
	 eKxkh4qxpUydt93Tl+/FpxSWl3YaQKNFLuZW4kFcj5uuW228WeZwGcphbibjZTCkLhtOL
	 rMB864Owh1Tia9+3aUfz2ipivTLKDABuQzQBL/oDyeUo8nWE1ik6KvnVtlxuIL6mSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
	b=kR3lkPgvqXRgbK+Y3g1Oo/62iVAdq9u2dKCzdBcEWpLJdDu9aFUSimR0gpDgCuax8P8f
	 IG6Bpy3JXFbn+FZiD2HPXB2NqyrZC1Njq/ROcVRshypkgK7OiMIyhPtyBCBHK7ldOWUp3
	 314kMgcD0mH5XTBAiwUGGNc5do+pdAJCRpSahqkX/e7GROu7t3B4E+GkDYNQzgHEozkyY
	 QtkrEWdm5mKFGYg2cS5qZO7dPOYsJI+VB4ON/wslQnVYlpkABYXZqOon6yMoECbBg98tz
	 O05Hd9aUYn+ZcWijyLkGT0AStYTCx+d7FjdgOceLIBLhtxH9pjN3TdhkSNz51hIK2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dpFA7/2v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDfRUfy7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CB9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpFA7/2v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDfRUfy7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B37n0sM3263763
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=; b=dp
	FA7/2vUX5cprw2l/UH3JX45UHXlPlY0DsWZF5cdeatu46j/+WUMY7uhhWyi9dqnh
	Wzd9UygKos7zlP1g8AqHPzzibzTLZizmEaFCx1y+pxBrH13S71Dt+6spQGOOkCvG
	vew+3Fvn/g/BJD0LbkGszNnlpNb4XbxPaU/Z5lF7KrwozjO3VGPF0QwRG82mwJgI
	P1GOKh+v7+28dH+Hm0VHPdnGOWAdZQzsRJcYgHCzEKScM/WYZAy09qKh9GA2U7hT
	FU8gheh+ffCvlfYP+TUBeY5kX6TUn2NtJ/VOLuTCnJ2zHDYdV7AjnpoQtZAYIero
	Dum3/x+3iubkVsok7Ulw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9867n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:34:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so2189803585a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286891; x=1796891691; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=aDfRUfy7OK+PRPqZxXbWDPLh7f5bY6kIEbR21WUGwJivs7gLuOaiGUtylNy29rrqcL
         qfIO5mOcFiPlveCJ6X1GnIJu89hG9F6xKw2FzFRJt8RSGOnqzy/LNpkE3eXdxwxO67XI
         HqlSZFGxasW1ODx8hdsbveHpihBlqk5WM5llZ7s/epfFcAGUAV7ohgeNWN0rz7ULjhsd
         8BmBwzomk2We10/L5gCQ+UTF80w1s0VwqKhKatdOUACAliAV6lWU8BUPGce89hvranCL
         rmP1gup2Vm/3IE0ejFvZjjJP/3YRPhB4+1FjyQeEv4fGCKG71EATPZXFaBYj9OYyUjfI
         LpPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286891; x=1796891691;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=ogUdXsWoTdTaW01adoxYc9ZEqy7rkX59TVkBTXxsAnnzEaaL/rv5mfseuvXx+tWuxS
         aTi3JFT4agvdviu18cKDYUMJ7SMtcubwYo8XwAX6r43eBoOXvIGM1iwcxvQ1hFxkkXWw
         LbSMGRN3lte6dPNrNx/0ZmyVH42k0uhXkNraCd9XTuKOQkIi3iCh1I/HhyT3d5dooeXg
         tS/b27DfuO+cqHNPYoIIc77aiCUSYWdQx3MQqHnjy3FJ1xRkbA0nHh8yWNbacDiQbQ4q
         8imh/De99a+seMvmxZhs9KqRqco/VZGJyzhAlM0BolKsWNMuRP/fTNx6bpYYQMjhtFE8
         FA0Q==
X-Gm-Message-State: APuU4Z/BxyXSJdPsa7bwQ8Pj+4GCwOu0e16JySBwjq1gaBwXhejT3U8a
	RG43K+Iv2ZMfQ9ywHAN/u3NXN/Afs4HhPqqijt9fJeKg9uFtM0/+qkCMndES5y4+o1RfnH3Tsan
	s4bxS++JYTN/zIJN/fCvMJyLEscdd57gJx6vg7Hu7U+09X6MVhtBz+evpRhhosOmpPKum/kPxMB
	pOGQ==
X-Gm-Gg: AZFdTZdDMyD6zRSBQpYEEf1OhgZTZpFGROd12o9jXgxl2Muza41lzif1Cra0b20z0Bf
	kkcq19pdeDAOT+xr0PnJYUAXW2k6TBSLfKwzF9P6mo+4HGDzo1rpEK54x5FE5jPdqns6HK6LGeT
	IuEAffpXAJeGOqW4CtLkgMnTWw7dto7uvt5+Nta7Kyuz541QANjO24cS9Lg5SubaX7D4z7SM8qK
	zLBpZorrPQCSdR118Pkd6Cl+zhvEBMA9i5mAI33s1PYLNmCO+Fd+ztmNLydLDVuQWpNPycMWzb3
	zU337dWUfzKLagy0+WHCLOqECu/i7EqfIX39yU6dYNhUrE09XUbbI+Gcjmlo6YiuwzMJGT+k3GO
	Dq4dnQENybsCA5q7idPisMbxydyGaZUaBGQFI6YHL9pAOLieWLtwjOJxmd6hRWEWemPc32IXEsp
	n7SUk17qLQ0sDBGGIGjy2o/TEuY/CM22T6wkHdCV/LuAlFRYY16vbi+H9mozVwimlCUMtgRrQVo
	wk=
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420676985a.74.1796286891091;
        Thu, 03 Dec 2026 00:34:51 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420674585a.74.1796286890640;
        Thu, 03 Dec 2026 00:34:50 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc71524f7esm1263573a12.26.2026.12.03.00.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:34:49 -0800 (PST)
Date: Thu, 3 Dec 2026 09:34:47 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix4 for v7.4
Message-ID: <20261203083447.GA135282@rayden>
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
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1129ac cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: LZQbImY6GDfqdhhB4g9fbI-DsHawIGrk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX1uuov+cZR+V8
 5gAWWS49sddBpJodVYkzholF+SyK7ljzcqX6fLoiNGaHneOPpgGlm85qpxaeO1KSsQ8ypT0vVkW
 bMI66PDZ2i0J6bkEBs+ujoqYinb34/2X2h/4+KLhk0Lp+OyaQuuP9WA4iHZoebXMHC8rJXMvy5q
 VuMty3tnCpzFWNvF171njGKK4stRaR7pkn+09vshbSnz6BlqShCk6QGp/j5s5TGsCWy3REaHMge
 n2yUliJ0FHZBR1kJXHgItWOh5KAPOOlN1Tfj1uHy4heQrhQc8I1xfg6fi2bsV8uVDF0Arbaynzw
 Godmq+0beDHShvCPg0N3PypMg/REWczjLEvYNQBCsBAG/mmPXwHYo3cNQZrTWPE2yQsNPvaMc04
 b+V+437S6k3Ff4GbJO0suLL/6vUjTgx2I/dor7NU6ogLKF1ohJK5Q9oPNvxudwdl0ozeksWe5ch
 L/AGjDdWZgErV3t5qaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfXx9zM/ysBox8V
 daw3r5pfloxJh4QX8Q/bnxMI9zcmTmzl+o/vVwAZs7De0ti2WL47XM9OEF4Oar4VbZNkzIDvFvA
 bkQy6vPiM26l3adBUUKtBf4D4eUfLvQ=
X-Proofpoint-GUID: LZQbImY6GDfqdhhB4g9fbI-DsHawIGrk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030033

Hello soc maintainers,

Please pull this small protected DMA memory fix for the TEE subsystem.
This has only been in linux-next for a couple of days.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix4-for-v7.4

for you to fetch changes up to 6a03553ffeb58e618b8938b11f59b8c8729f278c:

  tee: shm: sync DMA memory for the device before it is lent (2026-12-01 14:25:17 +0100)

----------------------------------------------------------------
TEE: sync DMA memory for the device before it is lent

----------------------------------------------------------------
Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

 drivers/tee/tee_shm.c | 3 +++
 1 file changed, 3 insertions(+)
