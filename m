Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288818;
	b=CcJGrERHjJ9Q/P7MGpxL4Wf0Bu3ozk+9ddwpzUYSN6ObvUARkO+sldWzj+EPIPFeTwsz
	 LYahGEAn+StpI5fCfRgpdLRMPv3MUtbr185yBQaGp1PB83LLTLixMAYDlthUP6kYTfbmZ
	 kPKvUdyeWG8kzko9nw/VpcVy5nLNH4p5jutGvU9j5IDmBwSNIOtH1xeUpB1HnE9c15CAi
	 n6UGoRwLBViOMO/50Hv8fDUEe0SuQQRD/XodyIQx0FP3WNn75IYetliNn6dB89sulo529
	 pH+TovhlAPnvsVkCVKBmWU6C1ljO6+41xwjzLP2kQnGhilICQU+KHQrK0Ew5OpqjfEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
	b=V/H3MANwUTyRYpQhD7tlkM9/pKrLYjD0XdlLCvr3DILgzhfTG0SOAwb+gjON28WUCckm
	 Ky9ej2WLjMQXIOgKIvVOjJ9/u64NqMrLr47Cw4YuI3qMaRaTV9uuEMF+pY2WN/axEX2mu
	 Qk/VZNfsiUPincQkGwBCxw1TlN+j9G/b261kato/7dRUXtapNN/YFrBTpr44srSsIkRh4
	 6Q+1lT7XJEW3GdBgZXYcTM18rCwLO6ELhh4lk8cIooRPwgkfJVhNB1Gd+J/AY6KzXZNce
	 OFGbX9gO2LmxvcvlukJA6fJP02xRXwdgmfWRpEvRoZC5mM6H1W8ua8JXlyiXz8jbAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K//EJamM";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K//EJamM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jsgK2205434
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 09:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=; b=gQ
	2jnfuj6Sq2O0YhCamLEz/EbtiSTZKP21E7soVHIwASfC91TSffFh6oddgFK5tuLM
	t1INAUc+AGW0yuu4T+rKqlfZeWyeLkE8COMDTIlJW6N3UKfsc0G3OmF29TaXeMqR
	D6Qn2UTfucKVtJSHYhSb6+l5q5Spx9cftm/nuQylyxTEW21GJkkOwdsJj+dVOCm2
	Ibz1RP8ZPdAkZsmb03ptbgtAgAYHpUcXaKV1Hr6YyNvHdonfpN6hciOM8259BxIv
	S5UIcxGxeWImwEXIXxJlZmQVVRSivLO+6wbO1Zp9i5tuG+jWi+q+PLyVr646Brgw
	Zc6ToV3zdLqN9VxJkLcQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g8w3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:06:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so2752356385a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288817; x=1796893617; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=K//EJamMIcGWGLyMnAij+vZwS8G/rToprDDb46sWhTBJoZzS7+dzXIj9AXHxPF66Sz
         410RJO3z66iwiDjSJp+A8+5s1dGbd/G45MN0b5rWU+qZ4oaVng5mAbRlb4QtdYOYo9sP
         YiqGTHroUXbp7I7mkLWkQqf/32M0o5bF2MwYKSKic0oKcARTLG8QH6PhjqzNbsK/hAUn
         e10qFh5ETDUSqPfWoJ7ohmmTf6A/xXQqDUBWdVU7W3+HR+Y91qqgHo0quysN/6tECDQd
         6r6aJoSiTZclppie05xlo3QrpU5+DIzwRfAUADhhCr95z8TTpkUxhyVpmTtSjfSwX6ro
         CmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288817; x=1796893617;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=ARut7RvuNX5kf4v3z5kKWA6Cogx0SwWam5FAlViRQLB2TUjJwk3PNhskPoeYjOA45A
         vAErUqY77r4e8ZAhL0QDCqStt4Nrjg2079Xqm84HS2i0mMml2yl4vOqLcGg9JeMoIpD0
         tycniIw1VMXvFKPJ5Qa8XjYuQ+mQVrdLRhziHEFGnZdjO8l+AyIkv6DgtVZNSWpNHQQo
         j2ixyvyGNtJs68o2AHsgluOUHdat5I8XKN7Ri1aukwb7aWgofqWkUxHN2FQpCTLXr8vT
         1WAmG9M8XuidOBUXDXnRFV5c4RhzRkbkhk/tppDDqknJ+tOi8dgLdKkooFw3Pwza6PF9
         dMGQ==
X-Gm-Message-State: APuU4Z81qYfVkMPVS3DtMCL+o6xoBIEQuCj6q3ixX/8g3duYjT9b5r9s
	luSDGUphAybNVQJIZSzOsVZYgDx9N2kaWKDwcKhwdnK43YtOjBPmUfljz0ifF8Zx3zSth41cjgq
	dPmGOr1a04WFypND7GVniBNX3CVKMvYi2T9jC6Ksg/rA4Yh/YSS/FIQI46YJvqsVWBJI=
X-Gm-Gg: AZFdTZcctugq8PDuLB98Ll3hsB9cB9T0LVmQpTBMWy2Wi6QFPjBaTckdSibzUKfPpvT
	ZS/INJ5jIBWACavOwcU5+E6Ov9/v/roh4EEsKpGuQzqUtzwt5EbigszwSVMnV5fc/a+/663EmIW
	F1Uz+plrKEfC7s6Dtla1xQuKtrbshosjFj7q/dre/RStQpeibxrLrEPaKu+CK5JYbfN1cPM9PKp
	Czu2nS2A6PJ7850zc2S2CMsv0+bCijf/wCPm+zIbEi1wjdkMzEjKYgfSP0aCS1go5h8VITi086C
	xaO3ll2O2STYE7n06+XlSoHenERE8wByWysv3Q/CdgG95sfFJt5vXVwLeQ9qCzkmrgOxOFRpfsX
	LaNP2Z14B3GV2smA8AtXr3l2v/RAQeBTvZXoDD9qGk42mGiVj9O2PoxdrQhgpWamtg9faHMl3nM
	afuxZExmpgwmnJxJbkfcVtoOICXXo0BOFMdylHc9h02DZ81Tb779wa2SmDXxyqyMynSxgli4SHY
	qc=
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848728085a.61.1796288816607;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848725285a.61.1796288816079;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1469279566b.25.2026.12.03.01.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:06:55 -0800 (PST)
Date: Thu, 3 Dec 2026 10:06:53 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] OP-TEE update for v7.5
Message-ID: <20261203090653.GA138817@rayden>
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
X-Proofpoint-ORIG-GUID: OxWKspk8bMznWN3g-WxFzarmBQTx5O68
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX+Ft+ZIvCbFrz
 /A/zKtGe7MFJfc00C5Of4LVQHof2NFuESjvUYCQ8S75cTIToZ2yEkH/14t9/9c2H2bP+c+4Nt+E
 0f2KyXB+swngm7QFBTG2QQCs/Vm+YIgUgtwvtP1G6PQoZTIgZi2GMHo7vNnHwOLDep7Q0aW59HI
 2fhF92lh9O5cGZyyJu8wxNkgzJ0snAIxLxSF5lMqZKegnAJcHFAObwyUupKn+habVwr99E6D2fe
 by2fbQsNDNY4xBkKb6bkCuBJ7lPnKrfuj+n77ZKEMuLMEiWG+KRje3FTEIcmb9Bnl618FzeMJN4
 CN6FB/BIc0k0wwujl8HJCoyyytu7k7BxseiNnPV9v0Ru4GoTwSIj07RmmePXtkJ163ScQJK2u7N
 CFtnht3i7iCKD910fL///Q4YOLzyXssfeR65IvueXNkxPXHzVmxoJQNBgOgWqLxOkE0/rfqLYfC
 6aHMJrTdaGOKrDmh5cA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX1dzERkGUOXuF
 cRvHNyUqPw10/lQQ6HJpjpYyEHEqq35PecnrfGHP2UnaveyAazZZVGzeSBGxgUhfpfNL/WeRmmG
 6J3JGwjHcb6YMKFKyoUf2qWlCG66+UI=
X-Proofpoint-GUID: OxWKspk8bMznWN3g-WxFzarmBQTx5O68
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b113131 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030036

Hello soc maintainers,

Please pull this patch to only build the SMC and FF-A code where supported.
The OP-TEE driver is still only built for Arm, but that will change in a
not too distant future. This is a respinn of [1] as requested.

[1] https://lore.kernel.org/op-tee/20261002145140.GA784348@rayden/

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-for-v7.5

for you to fetch changes up to a8f87bc58da17eef9467c4231dcb216e932fe055:

  tee: optee: build the Arm-specific code only on Arm (2026-11-05 13:38:45 +0100)

----------------------------------------------------------------
Build the OP-TEE driver's SMC and FF-A code only where supported

----------------------------------------------------------------
Marouene Boubakri (1):
      tee: optee: build the Arm-specific code only on Arm

 drivers/tee/optee/Kconfig         |  1 +
 drivers/tee/optee/Makefile        |  4 ++--
 drivers/tee/optee/ffa_abi.c       |  8 ++------
 drivers/tee/optee/notif.c         |  1 -
 drivers/tee/optee/optee_private.h | 39 ++++++++++++++++++++++++++++++++++++++-
 5 files changed, 43 insertions(+), 10 deletions(-)
