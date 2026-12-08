Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735559;
	b=JdJPEOpOpBYpfYM9J58o4XXPdh/h0RNLD8bElaF1WQ4qTvlH3UYBbVtxmg5ZMTTnvofX
	 eec/TRH79FCKjaw9NFR++z5JzWvmLrK6uI2f2ve41AtS3H1xuF+FvaioiBnWjpYLVxn9M
	 gtMuhE3l2VPX4AyIVgsYDxZ6dLb5Bhd7qGAOQ3SMGG470auaVU4Mw9hF4zdDKnEyWDmx+
	 LnPDAtrrvVX0XBwlDe5gCVUCJMMvEBWvn6LZ9ZkHxVRuXn5ndRUVKbMaOEk4w8coEZFWY
	 mCad8xJQgEWqYS4i/oV2+akRoeJkc2UpGB9F1Vt5PRvJl1Sz723ktBdv11o4Cqhvx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
	b=q5q1V4ZDQgy2f5TRsX7ELvd1EbrnxhNU2z0jEwMqb0HYDDeH3L4UKwEEXYNNvC84Y95a
	 KVddpmIeDnbFjZ7am6gb4bQtvX8Y1vQchnL8cQKvHRKAKVOnQqGu9ykV207h1q9KXAzmQ
	 BW3CHfZ9cMpzLF0w+P3jDZqny2DyQ/ASNMe5+6fdbfZu8lftgRoriACZ/KxvEN2q1wlto
	 6E5q8WWcA6UhVTy7janWTsB0eCGzL9RkE48ZDmRx1ewaDrowZvfRKi+cSiN7ITHuXG55M
	 93W+YQKHELbikxzkapTuFIlxs/KRFpSnQ8sjzXv73bToorkELQEYk5JTez6TVhCGPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Yn/MfNvo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9AA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn/MfNvo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB2QN3650924
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2M5aNr9JQg+Jbo293JpJ0ZGJ
	xHNsNQUAZZKLc5iheK4=; b=Yn/MfNvonrWNFP2dMM4kJgkorBAyjHhruQbQ3hTp
	9GLAN9bvZV0n5cGJHUUBTi82hlHN0Ykq5U1Fdi6nyI/Fd4M6BTC2sDuWJPihJnW1
	tnAPS3vHCCRsYakewWqGHwYVoKzaj9S1JkOjwm5NAxG45ScfLIZrAiawX+k7ctD7
	iWFLLbZstukodzI98L2Z258FstBgy12l6c74XEj0fXZPzAcR31dvmorxNDv9+JWN
	dLQxtimSFh/fpVRiLLYtbmP3qz3GjS8Ep/lxVPoObmPXCS74yL6CVwKsmTCEcvGr
	ZDNeGlYFm7/sYa5CRGa6Lz1SxregtpfAR1XH8lJfTzbFQw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j03uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:12:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so792508685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735557; x=1797340357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=JEDG8yNVqjF7vZFMZb4IPG4Gp3GOaGo+d65MxQcXTyOZqcBJzHUqN9RNSxcSRhE78V
         ybm2sPd2CgIWEQhA6kgKMW4YFjXqd5Xi66p9ecqn2Pm3Dw5ykOtzXLjd4svUFJFx/lO6
         feLcpvZfGJDyCkN4zBnlT7Ln2SigDU8IaEuOOm9syvfaGwVLqfU27UGqW24XSVp+NYRW
         OcUeEzPkqjm1C7f8WLIAxYeIahD71T+uIAOuXJBLPrmji0dI4ZrbNiqMw+XfW4A8PdYp
         zH3uBAp3icZY1WF1NWGl7oiMoE7iDihG3sRgA9XQTp87LPmVSe4Q7LJDtN4kse/o8Sb5
         cyPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735557; x=1797340357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=PK6tEEJKOnb+6kymcsFfe6QYta0pdv4MuxZ7PVUnPWp7XA3LrRdKrb9ODn8sh4G4S7
         eKQyn3oNZ7eFnGEI3woMuqNHFMK4H+QYpRVB3it2C9e0N271MKi6fJRX1fsfzdL3X8Ef
         hxnRghppbRnQXP7UAmNPpToRZRQsDriYnEUNmHEs/dZxNXgIgHHr9pSilPzSW3DSgJvf
         7WWxhzlV2f09LCWyUIg7EkfdCfsXn1y4/QqtTUlvqsbDnrV3gaPJEnoyVtlOfZAk9r59
         gEOEW3j1vSWS0uWfoO7yiVs7p8YJvaLfzzWOiL3D8JA8NfEgvfrD9/oaZ1ea8KaRmnlZ
         rKJA==
X-Forwarded-Encrypted: i=1; AL+hErEFxQe0d02oxbHok5m6oiaNGa38PaTv2Rmx8wAotuCaKbf0n2a/wqF5BUjezeISQLx5Choijvmpluf5OdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fyYT4oC4ptMe9iZAH54WvpPBMb0AdnIUQ5SjSVUmDLqQe9XJ4
	JLGidU5iokV0lpCmxqUg6JcjILcT0Zfjx2bVYACY98jmgTA6xbjl9bouRPJB+M1tvIMcfQgzZSQ
	KA9pZcif3aWioPcnG75L322v1aGFYmoYZL8P2SzuJ/+T9tR4UcC6bTob5NMFb3ILpSXU=
X-Gm-Gg: AZFdTZfDMz1Q6QaiS6mjtp4yFMiFt9MZqporGG4yWU156N9kec2uzr2xnPt+hB8zjbw
	5TRpSbG+XZT/jGo/6x79B8v442VzCvtkzSXVu/y2Rdl9lGlUDDfULWtOZPVR8gZwMDx54Ay4fcB
	D5pDG9e4BLPS+L+daidId2jdK6/vzfFr1cZntkBjOLo+R6s8eTRQL7sLrPi7j2o2jtE5r1TQnEc
	0HoczDrMvxY8WMBlDeuPYEIwa/VxuswyfoZfg0iUZTJnKR3UrWYevkIM1jJ4UIKlmrk8vyvOUAl
	9jPBylCv62Z8kliTvigDM8YKm49+hmQ/kUFUUqTI5dgiKfNrDGmN1IWBzvYu4KbrUmBLw6gMeOU
	Llced5nTOXEPeo1Ovbp+3g5UoqiA5oGhVluQdqUHXITxoC3aqa4IZXq33NSQ4
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124763785a.24.1796735556922;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124757485a.24.1796735556107;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe0f76sm3718746a12.18.2026.12.08.05.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:12:35 -0800 (PST)
Date: Tue, 8 Dec 2026 15:12:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
Subject: Re: [PATCH v5 08/11] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <v72bzr54wi5eyzzb3mombhgubepwkr4mg3xamqbagvra4yzpw6@y5yoxkspgk2c>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
X-Proofpoint-ORIG-GUID: EOPp0flm3fCAn90F6iNSUIBDg7Bri9Os
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX0eQ5srGpi9t8
 BLx88i8mx6Jbr3jK3TjTRZYnQvf1eMajlmi3u43Pe5KF7QqihHgCTbbqFR2p9cT+RuModl2YCzT
 Mpdpkmsn7Ni3plXcpmd/LZzMhlskzDHiSIjkTkDObI14uDCXTVsXECQurxgP2/R8mSRaypuPLUR
 7AwDvcAmvyMgGMREBgHrTWTnbVvC9n9fcEKRRajnh8wS+EVWzds9cOPa7qlA4IaoNMsE70K1Xkm
 l0ImAhy2VD9p+Yb6zJ/yLC4keC+buUkeyDGpMT0S4tX9O6jANDhliJ1MVGCi3rLQMULuhPWEwFW
 xhk340ootpjjUsYV8YOHNGII75Ghqs/5Ag3AP9Zm+62sDx99axcLF7YU/NpCofQhz2xBheV3iX4
 1Iu7Nb8btuVpuSWOQ3nyu5P7T6BUNteIkC5wjEr2FR0LnbRm7mp5YFfb7vnfycb7Th8kqPIWTvs
 uzKKzwOdYJbcNEHpaYA==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b180246 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=CjxXgO3LAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=mT8GlbVYyMX8hUwtCVsA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: EOPp0flm3fCAn90F6iNSUIBDg7Bri9Os
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX3GYQ6g4eVn3p
 nc99lgkw528t8/cxRg4e9/36fMvoyR/0sqMr9vXsOUTRVm30NMfgx1N47QyK4w4ToE/do+Z+VUx
 lU3ccNAETJM0EJsd55+qBXwXlBRDzM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:28, Venkat Yadlapati wrote:
> Kaanapali has two DSI controllers. Describe DSI1 and its PHY next to
> DSI0, connect it to the INTF2 output of the display processor and feed
> the PHY's byte and pixel clocks to the display clock controller.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
