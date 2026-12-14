Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247113;
	b=cfEciqKQIPgdoS8Vzm9BvC1A5ewIVoQqF1AoL0EiNTRStbaU9MuRkn10/Gc3li9V0qPV
	 tQY9Rr7SmFLE9fn+bA34yhti8YdDX5mW12LJdtE+1dDzQzK/gQT0WCIVrXkRo3T6XQDdE
	 IMQgz7MxAxMVf781Uq84lwwNW7BsSwzt2bsZtchYGefJfJ/10/ffiywsM8cAV6+A+ildL
	 yPQ5Zic4MuT43qKVBOxEXK3G9+pbn2R+OMbP4adWxMc75y5TfpHUBSqR8u06uOg/cbwpN
	 uz1dSB9V+Aei+rUcP6hWP8qNPeqLpghwJfuO9aig8OnTaYmdSFeAlJmhXCBXOUIFA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bMYAneUNazxuEViLllSYwZKkrdADiVgOBk2hiCZQrRM=;
	b=XSt075IWb4bgZSj7k2vgdMVMVY5GHLDVMW1simuSg2MYLa9aeYFIq7BfbAGC1XfpeGJe
	 O/nkpatlFq/KYoV1DqxWyFkAK7BAhuV4pcnlilvcVKmvQJ3LhGNZv2XrhMCePs2TSrCa7
	 /ruSKSr6mRONGRi3L0zyEr0wmyMA5zGDh54BipSWIH8RVbss2MiUWia1QHHhndCq/1/vL
	 P3csCIo1oMuDHlq4PULcyPiXlYagej7EqxJ8Kz1DX5NCra1UwK8UEraud5TUZQLwvxQd/
	 5ZEj9/Iwr6hGnWoifHL4EpfWDUlLrNsvi2MPzjn5xaRzfFLp4fNFwmLcXBss0AUqU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvsHmvgh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWWXeEVE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662BA60A2623
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662BA60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvsHmvgh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWWXeEVE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKtj1995018
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bMYAneUNazxuEViLllSYwZKkrdADiVgOBk2hiCZQrRM=; b=TvsHmvghZeWJvyYt
	2TTKrped6cqwywuXZ9z6NHej7rztnvSbUiI9LGY5Nwbfp5C9OJauhcm1Tkpa9rB1
	6C8xcAb15Y2H2rpmKRd0+HbQFOJPa0OR149z10CfEcGqZSCrtazi+3eFkdBkofM5
	ltEmnaXiX7Rdaxrx/TMNViSEQtC2W+/a6yKsU/qLDe7QW7I60mcl/g4A2xrKGpWn
	z7tffDUM9vC2njN+9sA8VYAFmuihMcffeDY9YgkleMFlC15gMqlhlhKWSIWQrTgT
	urB8ny0EoWrIXu2VwaWqlf6C9Gh2EsD9A8Px8rt3zdl1OmlcYhRrs4nMHp9IcxQQ
	cCI1aQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:32 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so1855086241.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247111; x=1797851911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bMYAneUNazxuEViLllSYwZKkrdADiVgOBk2hiCZQrRM=;
        b=UWWXeEVEyfWc99GEWWW+gK7TLpeQMtC/0ygtnIzuafFnyBJcNyV8IGrXX87SQFraZ4
         Mo0acBgvbIksWHzTbSoepPK6dxloPkUmaeS8rIuEANrerH0KTVeSoInPCAPgRpPmoCB6
         TBU/v1UxybUjxifT5LoW8A/2ZB+fL5fnxGrrwg93Ae4WikKEFog5h7DIJCBcxGIdjAjo
         yKVkYd6737EUlmKfqPb4EVmEcGSqfFdfAXjAGVGdv29qDVWzDECTNHdfiBQADj2SiHy7
         SNuiPrG3UgxaJhaIJvhWixgB6zgxBr9nyoFfKZK/gx5/z31N/aXGaw0gHkJxRyOww6BW
         l47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247111; x=1797851911;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMYAneUNazxuEViLllSYwZKkrdADiVgOBk2hiCZQrRM=;
        b=epb9u1nEUMF3sHtTofoHgVrUkeEby21cEDjJRWmP2fRUPG3gYovhIUKV2P5+ZCcBgG
         L4+mVyrOpRRzr8PIW1ncIoxrhi2L4PqpG0Fn2oN3K28Sao+z8X9rDulXWQ5orSP2h5xb
         SLRU6pONmKN2D1Z9wCpYLhplFUl6JfTm9zYW0FCnnREEmgEEAfIEXGKI1IV1nMt1ONmd
         SaliVpswx+DhZ0qxwk88G02Ygj5h1iBJff3pxHBKf3J2uDqw2kSp5ieyk/DpRbHEZWJk
         byIXO4v0fDZetbYnAc/4esuwevlLLcYdviNYROI35dkSxWmn8bjikgf3EkLfsjbY6Qo3
         ra9w==
X-Gm-Message-State: AB4q+uFiI/xOabyTmSfSAk7NsEwsnXL4GSjRymSay9Td8FxJ+VFG7vfc
	amlJimk/nlYzRB8XXg6jXkeddXuRZ3F66qFdHaYWtijMCPhjqpahn+03AG99WWoFiloWGg86UEa
	gNq+V6QXeEyCsX2dfWLXPLaLH6O0hQBBvTczjP6dZd9xxw8ByP7IclV4SYuOoblyVEB9RB2UVmA
	Q=
X-Gm-Gg: AZFdTZfOu3pv7N226gbip093vtPGqpZKzB5wKIidB+Fa+a0XqduRycSWgq3yBW5nG6C
	+fFIUVIW5KSZ9NKTlyjKOEzTAEWPPIpnxAjQE/c0fenKamKw/6bYZWXVLCDVUyTkVFIh77gBzJ9
	TQnMs4cT1yzwL6+hY2sEwhnifCh+HsD4oIQX6IoGmUDkoTvhe/X3lecJxAAJEUWFtyUfZ0TZuUz
	pd5CLpZ9NETVwGGx8VjbX7PDY6kkKSNsbi02y0zxR9Nc7esnSEmDLD/J4vUKaKmZQRpoZK4hvT+
	m3vv3slt8adbe9RGmRts2JlTz9Xd8IAPhWcI3AXF8epwONxn+iRr/9jNrd2+BjYZCSf/wy/yq8X
	nC0ynGRTGpPkaeE6qlU6B8M0BUwEDnNHrNawuhR7+lKbPvAguDavtA7aq2OVJP5UAsjQTAOUyPt
	zBa17EhVi0
X-Received: by 2002:a05:6102:689c:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7db8e1c3bc9mr3295832137.25.1797247111446;
        Mon, 14 Dec 2026 03:18:31 -0800 (PST)
X-Received: by 2002:a05:6102:689c:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7db8e1c3bc9mr3295818137.25.1797247110883;
        Mon, 14 Dec 2026 03:18:30 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:30 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Update the SPMI subsystem git tree
Date: Mon, 14 Dec 2026 13:18:16 +0200
Message-ID: <179724681409.601956.18442582796081847304.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211-spmi-maintainers-tree-v1-1-dcc0ecfb6031@oss.qualcomm.com>
References: <20261211-spmi-maintainers-tree-v1-1-dcc0ecfb6031@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: aIWGl0GttU3vK2QgYJlwR78_NoHqPXUU
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd088 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=DZmkoInScqAP1Kwew7QA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: aIWGl0GttU3vK2QgYJlwR78_NoHqPXUU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX4qo90fs5Hxvq
 nwnDY1k++BsfedLhJzHt333vBi7IIvRpDVVp1lFbpmMAVQRQNWPKHI6ViGLmB1wdtyToPJYQk/x
 Jr6ATfUg2IkDh3iCY6d7wOT8uAc+/4uiwQdgm6XaIcq/cXk/GbsXqms4n1wWrdNbIRGqbGFGjtb
 hqa65jSVOcKxk3dO6CvaRramxyjx2T1nbnRAeYLB9u4bLQGJ4/h22ARzLg6MFLzDRiIc7L6imEp
 J8BguQyYtn7wxB3zD+64/6KGQ5ux07oQbcrnlFDCN9svKpBD9HNqrYolCQYjbxEt8B/Qy9whuDs
 NgjWn3ak7xi33Bt9hRZjfpbpjeJbvI1Aabtejc2kMldZs0JQFS0qyLnhzxtsmU1+KdnRhyQ+MF4
 p8VPvT4zTZl4+D+rg9jqctUFqEAclPYiM+hxxScIP7Yno8U2RfaPNeagq8VAPLZtn0+3urNfXxq
 xEi1yVKvSSDLV7Y+EJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX+jgsh1id9oCE
 xgx+AFqnGRXbP1L8A0he40mErKRO8Cpo3jiJewHeiH97jRZ8n+gwNrSyNyKOVCY3OOt0RhXCdcN
 T+gLXK4Hxv8PS1V4rQuftK1sH1Oj6XE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Fri, 11 Dec 2026 11:18:07 +0200, Abel Vesa wrote:
> The SPMI subsystem now has a shared git tree on kernel.org, maintained
> by both Stephen and me. Point the T: entry to it.
> 
> 

Applied, thanks!

[1/1] MAINTAINERS: Update the SPMI subsystem git tree
      commit: f7e7b1765db0fa39dbbe4e64c8b9a1bbdc7b5756

Best regards,
-- 

Abel

