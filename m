Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657179;
	b=txjV2kfKw8Wyi9hjrL55yvPZ42lw/xdc7Xk+c6N2zl+zati6q9vQi7F0WCXLFHnzRDlz
	 MxPCPIChIi2Lg5BiPpFB4sOl80XJEYCdDmpTE57F0h6NLWWrbwbw7OMykgJ9jkD6YcxQY
	 tUjgRw3NgJfqGTYTVDPN2CiJ0KVDp2MJ+K0b+5lqZ/1adCu/MqgHjdrT41q3gqh40ck6n
	 1nNyrLLQEZEW1Yb+jOng0XWJ7lx1/jTMexiWVX9Gwai4mCBlCJIryR7AFYUYWQmc4tXkP
	 2sq97v05sHGtU9n2FUcT8IiH6QvHtKl923C+rVtXa2a37l1XpWFp1hGqoP/EBmtwaTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
	b=VJ9NWFZoO4RlJxmaK9K1OyJDdHIV1JPwLSxC54+1QlmtMMLzuMyARfH1qrvTXVTZq3CP
	 CLUECJqltK+prv5GYsjNQA7iSSOeEwcF3TyPykF5lWGLwSt2ijzwRjJVY+1gAK6qMg6Zp
	 iWoaJmhhK/2UcJnSycco1wZR8G9WoQ6kiDTjOZe/TpCpRQJ3P4XotsrcoTxWHL0IwjLse
	 QNJUDmuzj/RrDUqoCWsoxXw5YKsuW0Tg7qDBaKW7iwaMyOmkTvqTjPkAz0fLR391sjXVW
	 lEhsfskvPhb1I70dXmXhAOzD9D2UmTi+oxXk49eI2ixxBBJqkiLYdUOsYTJEOKDbXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8N+nxKm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ay0ee4oJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C16C606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C16C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8N+nxKm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ay0ee4oJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7oN840476
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=; b=R8N+nxKm3SafXO4K
	8029WYlxVL+Pae5791LKUqrIVxpXYS4rbI92HLxVsun5yW6F0Oh01N/XJ0E1oH+w
	Kz5wY1m/3p4+HZtktfM+ShGaWuQdFQgMR3sktksru31ipwnKIaMDRVZ44yCy/Sdi
	g7Z9AlaXhEbgeiB85P/5Z8jewZ3wqCEPKLqDfbWimxk8EpS26dn2lEM8I1XTHt/O
	76p4LQpf0G4e/pDjy1ICjfm9YyoIyI/tLTtkIyVW7H+lHDQGTPDvDHoWSIE1ZEu/
	VzXqQQ0HeyDZYQqo8gGIysDRjQWsSabKg0hB4U61lWM/vAiJmClTa+fpRMJbq8Yy
	uFlnew==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9j96b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:26:08 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so2554554b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657167; x=1797261967; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=ay0ee4oJf38qa38FqdkyvVQudoJgocDqKx1KGQJSwke9rposP62BwdIdPKzZGy4O92
         r5UY35389qcLxffHhdxgmxPlA7D38gw1jRAHzsOSxJIulfFYRP6v4dxdcYIxHbsH3Tfj
         cqTAsgHkUj1FzjJ4bqLGWR5k2IHAIIpZGNKHWkgGCMuHhD4xXGtB/CoV92zRBS7sFwmA
         SuLR35pAMfL5ZoNxjyVgFVF6UBPRnCsiiAYfmCV7wTZKymtnbQAkB2ePAeCqYduP+fXN
         tGbRNy6GMDNl+Os1cdgr0vPUpF5bITaP7/5jmgom4x66hrpDq9thJFFjEJQhOxGv+S8L
         ybEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657167; x=1797261967;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=jdIlewb2UvBVXR6za21iclLtrN3YYRf+22B0AkDh0T6uhDwxaJNMSm1wnFCpFZp6/R
         QLyZeVbqRXr8yE0/rfaCY3eo1G6Ma3xjKdxatD6IDMAZ076AD7Tr8ZrWCNnWXP0AeaWS
         vZD3tZeF+Tu3lMpvUkN+qj9wLFUgTyCmwRMsPXPTBhDfFySHtbP+ifDQI6HScnLt7cgP
         xfCKSROrk+zRKN8ELMTftaHniV8+9jMVvaEjl3ojRxISHgMyORiGpT2/lp0sgZwL/icS
         QgLw11IVlQoZ2c5Lkq98YUvMIFjFVflPbbceffVDbzyv+p3vhANQLJZ2Et2k+6WFBSxA
         0lFQ==
X-Forwarded-Encrypted: i=1; AL+hErHwIiZDJtLAHo8cJedIJootEN7hnHsMtPUjwo+qCQhsVRdoIOzM2bvgvzTvcxo4uzDIkRJ3pbaYCx2j1GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jgc/S4Mzf7j1XsTDMHGIbYWCOnOP35z88Jp3ZM7djMKzf//n6
	lSr0EgVzWlrZljhAD4PviBBXFar6Hzz4P0xxlkaZkSZC1anscCXlPRR2DvOM4zg+MGMzbieV9CV
	AZjH5VPEh0T/7QJ1FJF2D4TxP61uWdOgGN6WylJtaFdCp05hx8ev8XFI8fIL5V4JC8Fc=
X-Gm-Gg: AZFdTZeTMJns00CIPHolRpq8bKSnv2PPAGJP3jXD839wXDsOy+9dEwAcXGfJSul5fuc
	UC6PzPShfFfs7LK8UE7Wu2rizn3p0XL8yJLnDXJWFONorcXxFsi8MM9jrDJ2kcmzs5tQ9hJIIX2
	ynJ3Ycdwu34XtITS9WY1e98pq6i/phjf//BugbWZ6KjGgX0n5UidP2qo+PM/ZpUIf0HShAJfjgY
	N9e78qhAM3WSOa5+KKacSXZlCxYElNE88Yre4kJYzyvvBwAAQ+c08eqt7AEH9Zzk9/1BnQ5+cSX
	jSZXxMPqRNip2EUFo1Fgtivzs/P/BBuAbjR9uAMST5QwLzTYnYlNGU+UF6P4DbMcICK0JMSAzIe
	vdn8crEj5r1YDIZrTrSmLsMFJ3sMHAlIXlrjnsLQAuG7hmSPDJHiFbw==
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778976b3a.0.1796657166893;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778937b3a.0.1796657166302;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
Received: from localhost ([104.234.142.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fdd0csm6162432b3a.20.2026.12.07.07.26.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:26:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 23:25:51 +0800
Message-Id: <DNELT146JJU6.3U5AAYZVQK4QM@oss.qualcomm.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
        "Palmer Dabbelt" <palmer@dabbelt.com>,
        "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
        "Sergey Matyukevich"
 <geomatsi@gmail.com>,
        <linux-kselftest@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
From: "Ze Huang" <ze.huang@oss.qualcomm.com>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>,
        "Ze
 Huang" <ze.huang@oss.qualcomm.com>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com> <20261207141706.415962-1-frederic.mahe@cirad.fr>
In-Reply-To: <20261207141706.415962-1-frederic.mahe@cirad.fr>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX56WUxBGNs5Iw
 ffSkh6haMUjl6OX2AijW97bdfJ/btjmHpr5ydflq0weaw7xm+i1yvpRbghpQc+2dv496dbPsIuD
 3wLnmBkpJIGu+Ol33UswXUkcjWVXv4nITE5fi8n8SgHh/c4dhiFERvqHGC/ePvKiOAxbcPQY/UW
 yNfuUczoqV10ykOqaMmccZDvfYK1Y4lEXk/P2Exj/OIZAIMsGwmI4OtRxhOh7GavCFvtV2LRozz
 fqEXTqpX/KcqtzJXcZTMLWsvaPA/94k48jkvnaVSjAoTr0sbwNif15qPc+0Q7iPeb+nm4j5K1/0
 DLQqEWiGgFmO3AmUZr2h7slMFqzNpJcm9EkdqedpL469lcTGJf4CAnzmqpDwBVL5gZv5FER9uTj
 inBDtiySSTqM/TYJO7L65Px4H/jBhBuR07COqjkYEa3zXOotZcJICvrDqBUEVNgvsZhZeGbtDw3
 XY6HqJNv68K+d871k0A==
X-Proofpoint-ORIG-GUID: Cjz5-YQbJYkDM3b54k3FrQanmAMGRqir
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXxTLKgfnt+CfX
 Gcl3abATuLmim04l+O3E5ZHQfwZzJ5yABZ/FBTdqc3r5CFn4v2taAjrLwkZGs+892EF0tt+y95O
 VJvZqS+R/xH1gSAhBEsuxDVkyJfsQZg=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16d010 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZcjywweaKgzlhx7i7WRuEQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=youbC0imLoITvE30XYIA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: Cjz5-YQbJYkDM3b54k3FrQanmAMGRqir
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

On Mon Dec 7, 2026 at 10:17 PM CST, Fr=C3=A9d=C3=A9ric Mah=C3=A9 wrote:
> Hi Ze,

Thanks for testing, Fr=C3=A9d=C3=A9ric.

>
> Tested on a Banana Pi BPI-F3 (SpacemiT K1, VLEN 256), v7.4-rc6:
> validate_v_ptrace pass 14, skip 6, fail 0.

The six skips are expected. Four cases are specific to XTheadVector,
and the other two are skipped because VLEN is 256 bits:

	v_csr_invalid.int_lmul1 requires VLEN <=3D 16 bits, and
	v_csr_invalid.vl1       requires VLEN <=3D 128 bits.

> Testing done with the help of Claude (AI assistant).
>
> Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3
>
> Fr=C3=A9d=C3=A9ric

Thanks,
Ze
