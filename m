Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260056;
	b=R1SPRZTAhIJ77NZiluTkhKjpEgQ98+bPXOTOTk+oUxIceTs1VI4A1ZdSjE3cHo/ZVYPC
	 sGkMVgyjp938QSiFdAB1uXy0aq6l8hlA4OUvTMHjCN+xijyiZdQuupF/ts23wWfuKuo//
	 BBArz3s5pdJUFfjIQOABHD7l0U/YmTTyiIjSP/pcdfwArlbiruEWkJf3klxGi88iwMKLC
	 DUktBueJG6DqYgPR1j+G39pAFSWIvFf8msJg+pKhWuzekiscHlv5G2FU1CF/4WJqN7rTx
	 A/l/efNTMA60R+mY9n37NU/FfH+E5+vuwNAbsQsB+NskdQJGB9764GjccwsmP+hQ7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
	b=BJqMv7zaY5joKTIKfsj/qXZxWLhdtfh/UPbexmLbThtklMr8RWRo2Q9LiqV0i/cR1mCr
	 DDWfLAZUEcPiQRS2O4Hkgqs3fcfuvSKykNaYCwYeZsB6KmD3s/LGVxrQYgxxQ4kmigb3Z
	 B3z/nMijXeqmmaxhyB0saLN7zNIReh/VNTkNyV2DXdcPzfRr98NUYhKkU2d5oTB5hnXtc
	 WXJCfg6ECYhgFXwQkYnirovollJWTN6iqe1olA3yNK2tlRAVRBgWeEHSSoIKbcLYpUBMi
	 GAyM7LEuVSu5nfNCdmJaJHkkn33zdjJ5JXdlf9CG6lGktRWVa1zK0xDV/x5AFjY+FGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PqoO6+Cg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDvqYK6O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E722606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E722606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PqoO6+Cg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDvqYK6O
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt3B367563
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=; b=PqoO6+CgdHp6uYXC
	HT+8p8OhnxRLL/Qwm6hjDBLXMqa/OtGZAqtBR9k88TJOBmNW0Te3WFVvtynSNPOD
	gRPyDHziUd7cGUU3xba+YB1eNdwSxTT/bK+gqv1aHG983ZldhqATwDgDKpjwfbF+
	vhtim5BcNrbMX0hgSFtKTd4Vn5WXlKlYTpm0P4b2g7XjPlUWfpBceAdW1+GcE+Mf
	DRAnjbQPg4aZchRnH9AkqdxOW/GuJLMYwnRio/7V2PEnkScn7HbZYRho6G6CoPkG
	9vt6tUy09SoUnolyTCvpLy5NVAzNXaRhWz5iXmR0qLGbZz1yKtYusvTL0TKKZXEX
	Jbgp2g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2haa6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4569887a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260054; x=1797864854; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=FDvqYK6OiDi2igN3wZXoXJ5FkZKtIvvSr/MX3b56dUjj4InITl6v5lugGp+PN6Vw1k
         7uNb4o5pR4XVbL2fjNVEkCwMfugNp7hgqRpJo70B03MHNcptq5vkKUQFjZ0S//gmPQXR
         9C4NDwHx4xRrrH34xQqjAXJ+wJCPwuzbZ1TVy3XSS2wXTHG+r61f2m5jCDQO6+8wlOH7
         Do5YjPPYug+NSVOWts+I7P4B7Q7vCUxss9TkWG9R+d0M59htV6aa/dS1Axx+bmyJUy+r
         TZnFhpz0X/cJkfxbpVLQ91I7Egm1nYjLbzmGYyD+jOSE9ZmsykEGgi+OjC5w/J1vyUUF
         qCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260054; x=1797864854;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=r49Nosl40EdkTS6PxAwIyz+IrOmMO05A+v6PX56yNF9a9Ba+rnTgMdiK2loB/QCrOk
         DzqCyJTPukWk/u18JtWGZKBWy110DSlKDAHBo1yesdmXEzpjnkDMjVhN/XFWnVMtYRfU
         XoD3WNscmahPbEZHy83AbxT8jR4/h6wzrKtBwC7e+dJglThDJ3tfs0EZF8hMV+Pt+x+T
         GnWyHjjMdOWmIiZ2qCEqbpqCjAHQo92g3pWDqPuuH63fhlKYrCc9o5hZ8oydZW5MUCjx
         XFsZOhnlOgc/LeUvxgkvzsABwQPdBQ2IcGyOg0ZS+pW+H3rl0iklV9RcrJsY0/TO2uUA
         1afg==
X-Forwarded-Encrypted: i=1; AL+hErF6cpu1bwtOX/W7xeV+sKWX1bIGOervKvfsZtOIKiVtjWwTSDNgnt6GSDVEi1NC4yiU1JRnVYRp9NOulQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo/8e60ZbEki5ijXMBiQft0Z27LnILxILMEgK6G6moXtldGMpo
	BkfTG0tO5DxmRK8k6oZTewfKKQJQKnqwx0888gKUMZFN5SkqDuHoXYZqpSin1rxv7VnI4AaKXkK
	yRHqXP0q9OIDbh4KkQgL8OmwsR+iWa4AXxOj9pSAhEKnUifmAYKDX0fWHUyHIimhzd68=
X-Gm-Gg: AZFdTZcOZ+m4wSqZOe8gdVWCh9NgVXP+PfSdT89Ju3BiIjfrROwysil3C0TV+amgRGM
	b7YdP54OXi+4Et5J02i9L52ykB0RbkgS0lR4UpbPl2h8/0BUZLkE4bmIMIACAkKlDbhrkJOfeiL
	/RUBHJpjCTb4HBhqJbGtoVhSWWiHLLNxHCVAT2ErNudajX1rhOKmo3XYSxdIjNgxLiyZIGgnsOk
	TtEp+WSbj2awkwQsny9ovKdFdMk1JjhZHgSoyCERukvQ4eZNWtzTQIt+a30dxbq8+14Fse7e6E1
	Osydc0cQtrnYOciDM5EbIrbWFk6Ac5gPNUsnTlxBTmxElfjF01LKYEAJU+0kK1CVQOMGjkJZ4KU
	pPaMkGQ0dwr9RRZGsrUGnqWSEKcmdJfdM6wKdH7taSf9yW3zzI6T0b/0UVycGpAYaBMxYzaCADx
	w1g+s=
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070345a91.4.1797260054125;
        Mon, 14 Dec 2026 06:54:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070303a91.4.1797260053616;
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:13 +0530
Subject: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SZhdWkREp+gYqEenWqqnebY/A6g+ulHtjenTMoiKavg=;
 b=VOtmvfSIW3JeA0KRrEfdxB9dABqOL2CqB2Dg/7Y+DD1GMe4hox77N7PHLu6rlrlp9DuDPO6kD
 5/3SSpui19KC0b/QUKImI8s++g9eL5xvL9VT7X1tKpeBc+A0JqtM7/f
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200316 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: 6v6tcWCGICZufgEY4zwcMr6OnewunqlM
X-Proofpoint-GUID: 6v6tcWCGICZufgEY4zwcMr6OnewunqlM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+ZEqWMhZC8iy
 /DfHd3vr5opX4CQOMixCUS5RmYkaj/3dxKKR1hJvvP38o0DGwespAbf42lmom8SIv+WyHpemCgI
 3URgZ2zlC4q/14EIXRsLV94JAiBkeAirKKEx2VaZDZUxxp+VP+PBXrw/jGfhgX99bYLBr/1KW3J
 v2MimuiU+6l/Dk3dtwjk7cAUCiypA9kMr786hO5VQFoa+geHp4nPg+HtOnFmptOqeAPTf6APiml
 LWHGlWrATAlwzT3ZG9kCSe7DQMslU9nyOuNoKFYrFF+0WdiKC5A6lPSW7MATO+mG1PtXOayJxk4
 OfmRjDV8xMTxNIwEhZhhw+jEsVN+yKoSDqhbO1b0+r6ZMrhFLKgX0B32FpLVqN9m3wW+OMEvbvv
 pJWlerSgIEZrFB5HPPFNC0GLeVYC4KN3tA2QxEi9jhO2FEJRd8Yiw6MxwDc3FwgGwjyNOBSFw4V
 Bl4osSwTi1Dzg5tZcgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8PjLmJw6jRVt
 5G77huhZeCrNIxMWHI1PbBckQ4Ma/fjaTWtzlJiQ16Z19S2o3DCgjNgRB+lcXhK1Xogwu1i+gPn
 wEpnIg6yfc5I36wSGDsDOmivxrdVmwY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

On probe the RGMII link clock is initialised at SPEED_1000, which
translates to a 250 MHz source clock even when no PHY link is present,
drawing unnecessary power.

Initialise at SPEED_10 instead; set_clk_tx_rate updates the rate once
a link is established.

The DLL locking is not affected by the current clock rate. This has
been confirmed with actual hardware testing as well as the fact that
the existing code performs the DLL lock first before changing the clock
rate when the link speed changes.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: add some details in the commit message to address concerns raised
by Sashiko.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d14bfbcabbdf..3c5b0acbb2dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1

