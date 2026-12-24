Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125194;
	b=V6XUQfuGhKUoGz4p2PUafbHaxFRqMeQt9UWac74C+mHuiEDvLuXdv0M61WeF0ZQlTMEW
	 pkJVYcOCI/xtbvuwYWNwKEHrC3Pf5ffFyW9QAAPrseu+REk8ZLUzcMpnUbC4P7h8GOrbD
	 zTSKuNeV5cULCaj/Jv+UutNRO7Pg1JuPFfpnSg6rKn8t8PTNzSi56CidVIE/3UIXz0H8I
	 rQExX+kb3S/1FE5Wp2Ri//hF6vUHxQA0kaVDnsJ/e7dBlxhuEkfMQaLOEFDR0zd7nW9M8
	 vgVtGWCn60bdnCgMapYXaBycYAF4XTCgsoxKYSYpttp10RIuZJFpJfpIW6CuFdbKG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
	b=f1tIhyExALf58rxx/nvJr61G2yfbeksL2XBvzFABMd5nZ+IDKsucdOWb9Kqr4FsiutFd
	 XXI03cn4KKjMBoNRpJMjJCjyjIvddAMKhzK6/bTOFS6wRS9MIi7yZkvUzkd70gt8hkqVv
	 iiHCAeeHgN0/ngR0cDo/B9TktoATPAcqljxsgllVjqcyVf3yHSHJksb2bkpA9a0r33I9G
	 /42y66KjpTuFoAmeWdyUn4HkfTAV+eb7HFYSqvfZgEZj50ZCgPa1vyprDKFX3ZkaDaAIA
	 QBqW53oPiYmm422JCWGf3ImAk2NB+W23I9FRHRWirHREVP2Ejt8Jamqf1qE6pPxSfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB242606A691
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB242606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3jX41282533
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eoYXtBzb6ZspSSHu9TvBAVUG
	QQ70AAJ9ut2lwV1Gako=; b=Ryfu+YoaxlBSuA2haooaUemO1pDRLTwZoCQaY1z5
	v9e9GATqsqgNCb/2O07K/uTFn/8Eo5QTsCvdPxC/8GhMoGAbjJIQtoszMN3JsvC+
	hF/TBszot1BVGLEHnECk0fN87ORuGnEnc3uYOMdm/IMx+iwSPln5rvYlvwBOI8M6
	ykfEXE4kp/51w7qOdA7j4Xe+z1/82F6TmzP1Lu+ewLZC+epQoIkH2MG0l8ZsC+Eg
	gQsyM/RkgocDeO7sYNH8JfDGhufLtHQcByek+v++k7tzRPVJ7fBGe6KrUlfenasO
	DAwAMuJZMmZEdLRFfPCn09aDJe9FD6w/xCKqQtGes2oY2Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w8mfn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38abcd4209eso4649330eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125184; x=1798729984; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=Ns2GR7FmBOMXzlTIHAJUOyBjHinbAj9l00pQr37Yqctrw0O9QTbggDn3hAaP9f3rwV
         42CodgHa2LWK/1wDjOXpnOD7c4nFjvsr4cYMTwmE7Qn8+ICNJEkASvU845NFwdnNe3R/
         RCbEhN6b9R/8ph4DcV8LD7q69LfixlCkRM1D/hrrc8zaYga1NiKCRxDetndsiN9Zo3uD
         Xa6Dl0IdgjqttGJtbHHjSdydIPx4NoEDdUWd3SvFlonDtpbi8ViaTf/NduAjT4D8HdzF
         7xIKUbwGp/Ea69EigVIMF1KLZWB/+9Hz96fSIZrA2ZMXca0f9CZw9P/tw+8ZB/GyWPMV
         ibYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125184; x=1798729984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=iUYIjIyDVU6QYPovV4CA/fIq4ulY0I0vrnt7TvylflrQB0KsfpdqQvzCkLhxeLvAd7
         eOJeTm6cGK0cz3HH5CAuoYSSu1ZeN+mzZ3Ercu4dNhgoZ5nNC/mw1RDhNKasF2FOBoJz
         IlA/e5yRB8zlofFNwfpPuSaC/FNFFFMKw5ZEa69YoYioWYWUOJisV4JNjwhWN5SjlZtT
         34OWDQZWdB0baEgdKdLHNbG/yfxBocvFuJf5QOD2WRhGy+NVhCt+rFR7Vlg1lI9etrHl
         hHoe9ff0ftB1E59Kxxp9IuWvcAmAqkZ/HbWLeOdSwaQ2H693AyAI9nMATWSxOi2NaO8d
         HuVg==
X-Forwarded-Encrypted: i=1; AL+hErHmHsupfxJDSP3OrKQ2v1h7heBo6bJOU4i5vPsSAS1ULuZr+SrvYnm3hgjWnCT+8htLK07ezFuDZ/GjJvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaUZ77rCDKtHjNsl2+cmYNctC5KZAL2gGZ5uYAdXQ7dXOwbXEX
	oAvSOviokGwbchLUDTVvQ94erfj+wsKLN7eSHtfNROeM6ieVNB8uzR2Bsti+kxwTRI9iOk8JJ9x
	fCzI5nbvBOQ2bDc0Z+8Aa/JNU8IU8WULPVUeeHTpTAn+Y0IuolYbdy4/i8Emq8HMAhyg=
X-Gm-Gg: AZFdTZfqIbFIFSCP0s/QbH4bHEQr0hid1ShcLzlJkkqhEEV7F3GhfbZjqas57BNyUtD
	JgS266xRit+eqXo0Bo/navOr0DRkGOmZY5uw4iqpDTFrA5lY7lD1N2bxb5wWvUY3SW5RjS3uLlL
	5mxCYbCzfuKyzElQWBjd7niL202B4xctbufZ6xMn3yfNCLcUvzsSsYkWhLIWYFQWJ0keaeL9Cpd
	jc7OsnZOU4Gq1dob/yIUyNub6gfo2BTno4svFZAD9tyzPtfe0lsLE5bkEVAxgR5jnTHeZ2c0SBf
	L3f25RmtSXTjrwakZtJe027AVbR0V79vSuuPEIArrnAfTm1dX0NCUWcITgN7seV2nbahAPWg/h3
	ETnvdItR2+IZPGZdHDAJz/+Pq9zg09mXk4tihCgKeTEoVQIU1sowac8Inw7/3i9gg7ySGf10oFt
	UL6UaVtIfZrIyBkUXU5X50X/CgWQ==
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065751c88.0.1798125184197;
        Thu, 24 Dec 2026 07:13:04 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065730c88.0.1798125183505;
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm54040301c88.10.2026.12.24.07.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Date: Thu, 24 Dec 2026 23:12:57 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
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
In-Reply-To: <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
X-Proofpoint-ORIG-GUID: CiucGkk1ouruawjYwTsboG3hPajhgUbl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfXzZJLKvfLLbZA
 dBRq4GO7DDW5qlCp+r5OYqnX+/3hMpWWP9r59hUOhogHH+EaSVigLdiQAbO0UtQG53ukz54lhT1
 Ow80H4vH7cNbQAWWwTEFHHk8KAdce1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX5g2SFnNtvsuM
 Z/CPinHldfxXR1i3fDZwW3ghtN41iUngSMlzUTtyXwwo9CslppyOvFIWDwlYS73ZkDK86XpCVcT
 YL3VNr+6pBiZ1fPW4IX55vq7LiCeWy1ffUth3f8X+Hb7oAgNoR5MLFfrjpLhXEE1iB4iGZRbca0
 7662aZhPLDC4oADPoPmfBqCAV6/VnEeGEO+WevZk5TORGWYHo7Nu3Zi79wrsbgBS7X6pJD6QQ/8
 ur8BRk+RqXRL51O4XLxcvROjGc+74WIgJzhvUajG/9iVsN3nTISJPwgVc1LANap1XJ7e58fNkbc
 lCRJPWPvh6X/fbh/K7xlKt8ogd417zqNSNI22bwJlyD8bz0ol/l2NbbJp067vAOTf4syCDOHXWs
 Hfw/DrOmgcnQu5UZksgbQo4bwtY+NglJg/7GsTRH/KcobV4e1RYjeNTvF5CF3JnlkuUes+WWY2t
 ILYLoSQBJY+WffY+tUQ==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d3681 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Fh8UKyDMarCClESZkbwA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: CiucGkk1ouruawjYwTsboG3hPajhgUbl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240060

On Thu, Dec 24, 2026 at 11:40:43AM +0100, Andrew Lunn wrote:
> > The benefit is that the link modes come from what the PHY reports,
> > rather than from a list in the driver. The fixed list advertises
> > 1000baseT_Half, which the PHY doesn't report.
> 
> That is not good. It needs to be fixed one way or another.

I need to correct myself here. The fixed list puts 1000baseT_Half in
phydev->supported, but on Nord it is never advertised. stmmac doesn't
support half duplex, so phylink drops all half duplex modes, and
7.C400 reads 0x9c54 with bit 14 (1000BASE-T half duplex) clear.

"which the PHY doesn't report" also overstates it. 1.11 bit 5 only
says 1000BASE-T, without duplex, and genphy_c45_pma_read_ext_abilities()
maps it to 1000baseT_Full only, while it maps 10BASE-T and 100BASE-TX
to both duplexes. ESTATUS over Clause 22 reads 0x0000, so the PHY
makes no 1000BASE-T claim there either. I don't have anything that says
whether the firmware supports 1000BASE-T half duplex.

So the difference is that aqr115c_get_features(), and through it
aqr111_get_features(), take phy_gbit_features, which includes
1000baseT_Half, whereas the PMA read used by the other Aquantia PHYs
never sets it. Behind a MAC that supports half duplex,
aqr_config_aneg() would set 7.C400 bit 14 for AQCS109, AQR111,
AQR111B0, AQR114C, AQR115 and AQR115C.

Do you want that changed? If so, I can add a patch clearing
1000baseT_Half in aqr115c_get_features() to v2.

Shawn
