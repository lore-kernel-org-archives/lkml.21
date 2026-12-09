Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822744;
	b=pj1yravTOZ8ACwblUAl2WLfpQBpOiaPOIZag+yMCHl51WkMtf2NJRPwSfvKbFuWV4xDj
	 4vCr1N9a7C0kX+KSI9FGs6JV1A7hOZwcKBFtpIbPWFoHdUu3Wd1eQyh2b3dII4mt97BUW
	 lN2B0wEHsP3xaSMiqmErjanHqfHl9TMKT0MhnlTCdVapJlmcJQ0dewCSU//nHR7GyuHIn
	 9fxZHT/ZpmeE34PyfznS+CKivPlSj9t0qkSOnm3BnlvGFkuUrrfdiEPYC/st5J/XY0F6I
	 8NNUt522HOvKT873yrfP8i8FCV+zeuTyx45YdVQoQgJdmihnD+2dfC07miE178AhlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
	b=LkjAkOruDQbLw5NCoKuN0WV/h3capngDIvFqXhJlNpWvA2MCv/un+yPTOBHllpViG652
	 h1u+OmdaewtrkYUOFxSvVzcDgpmiCGBsXnXwu2SsJ5g7F+sNeBU+hJwYS7ppUwgiT8cu4
	 Y5Pftn3CsjR9V9xbpnNDxKlCl1rsiCuc3ugvF9+TVwl9qvMmYg2MExiU4Cg1+nEtKcv/1
	 SWmLsZU/FsLLzJbFrsuneKifW/zZim73K/fE0NxEtbL//71Cj0Y3eZXEURQcXlknS7iUK
	 K3bubPhG4KDqMTU0AHPwzWGRLyGY6O7hWScz8ZsQjplnMPF0DXkFLvVB2iH7zUvyMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAVC2DeI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31662606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31662606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAVC2DeI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASGHD2324392
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:25:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak
	0OU2rTdM=; b=SMcbvUErDAc37/QA/2RKIup7brQP2EtyQhNIHJXlE4euZ7iZ+68
	X7d4gay1a4TzNiDwGZDsMVLD/sE6xMKlnZcrtc5Aa2EmRE7BpdyVyV8IGNMZbHK2
	THZFIsQDLIjYIKH4T4cTfh+0lahwp5CULk/JPqVSaIynqPVYFNpS5wJrGZOo3WZ0
	uBimwJMpyYtLu9MfOpoItBwfaMtW0ziF7DJDMUbLMNuL4UnXV1AHIG2QiOWnPjpc
	tQWfItJnR3n/69kOewBtk0eUKQdu938EkECKYPBWL4bcQbX85+2zE/BS47SXpb4b
	v+k+rGbMKOnPLXfDc1DPA8Pb/kGx15rHiYA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhf46-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:25:43 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921e4a71d6cso17233126d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822742; x=1797427542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=fAVC2DeICO1oYxdXWuesfx2nZ7ydtawTHVhkXXOu3nB4THWoDMvOtdvAM5d3HLzDJq
         AoRzBMoH8n0m0OZnd0aRCBf4wFY1P9U+zz9sj4VI4whtniS6OsPNBibwm0uB7NrKx86B
         8pKnVDrQ1mSecIjbIYyqhmUam08fCKclt6oyFQMVGVmzc/DLnpn0vsldIVG69i0UobFC
         P3bgwUz1kYgTQzZDUkFlwsES6nX66XT6ebkA+sTRh2gM3PRm0jF9zwQ8patnK25GKUyZ
         ByTlOjWoIGnsF3ev8qaYQl+J1d8xmZfmd3lQs90sp/NkmW1da818Ca0C/p3tG3Xt+aV+
         FlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822742; x=1797427542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=EY6j8zosnazJoq50keQBZUXfQ4iazclXOcosc9gO3iAPdH6iJhBr6nn5XDFaTRP3/B
         XBHbyuLYVYbfB7+EEqUzyEz1uEdVsjDxmTgqa6NIxlK0dtMZLf+2nI8C+cBlXJcRkVVJ
         URudJJkR8sJWu4+wp4Dey/UfADm7ogGgUGJEOBO5KWyxy6vbPJisB9+doACCKP0TmDIb
         kcELSuAzB4LeqIFst/PpkXlRUSoghryD815omC+xJu+B4RQkns8H8RzKbaI0C97GJ+5G
         qEjCo6ymDnQqresJTb3dBYj5IcUYLUBMVWCQeEA7vCFY5ms/5fHwmxf9rGps0sxxNfAy
         83gw==
X-Forwarded-Encrypted: i=1; AL+hErGcPjJAiN99vg2hsmIETiglsDeqF4HHu+5KCyE4Q1xGWnlVsBEW7COoo7gSiRf9b62mhR3fOyp02+cAKRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ibrCEw8XzAlGOhcyT9z62QzWvkqLs3gsujWGmX2BOq3WsGyw0
	OPwGOV6x4MEPBMIkoahE142Af0fJjHt6gaiYFE8dUyPlqIakYS8UmIIYxs0e5pae0hKJ5YD+m4B
	gWinRxDV8+X6+3uCqnOUHYmC8g7zWprERU6a2f9G6qb4WMk6JhIW8qvCs0ddRBTUPXJgaqV2k/9
	I=
X-Gm-Gg: AZFdTZcCNZDx5iqfVBQOCIH5RclaLbtEHet+ihIUmTP7vqvlseEVgrcuIdWyWF60A9k
	JYyMoGnvzNe3Fg2PwSSenqE1vH4/W038zGlXvk2strqPgQnkw3z5FjPPDMbeSSV9djufgljEeUm
	RosQBCPn+KbGUDUK3ccOTNA9AlZaE7iFFnk9krVqGjdRDCunY7PMgCzz1LqSdHrN05nZvwdZXea
	GVAO9Rm9fAXImJETXK7VwH8VKu6OllJXHh+FQMm5TfjoJDZPuRy63+pjkKae5eIVZMtxpM9Q7es
	Oj6z3gd2h88rdkv+vwvnvwOf+2/SoFAi+b1lWVLQRLpsCDaXokDsO7rB88xV0te0exlFwxkNti0
	3JuA0MFiXdrGN2nithHqo1l6SLPK+3F6LPEpNgZoafshc6JBEjG2oToIp9vbSp/khMI2HWv+BKE
	CI3iAYYzeSPGwqQTfxpq5ZUda9+cwJkLk=
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860981cf.0.1796822742245;
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860631cf.0.1796822741698;
        Wed, 09 Dec 2026 05:25:41 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:40 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed,  9 Dec 2026 14:25:23 +0100
Message-ID: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: kygrH9-9wA19cYVInyPY7tInvdhv8XVd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX7KH5OyP519P1
 A/qx/1ZTGQgpUA3uLUahfZgVihS+S1ytbMH33tpwYAwUrxMeuRCAD86yyxSMSBr2W1W+JEhAl/W
 n/6ZVe91gYX9L81BKm0unJtoNdkG5ljhr42ZQflTI12yi5qSMPpwLTSwh+ynxMKHrwzrWP5DMVB
 XORNY95v0reF/MnvAHDHAQENnn8XjF3tkfBN+0/sJpou0ZJjkcjmYkSjU+qA7LahtfnoOP0zVY8
 Nz/8PW4sQdcpQtIIZbgK/qaGXVriXuemA8BRgt//eVJgMHt6r8aYYWg6QSvvT52A9T78M6t6kyR
 lT24GJH+6IgCIPnawpK8gOc+d0Fp4CtVZSLhZ7QCAWGQBmKA5/cJYowxM2vj6GYBbA63VJjRkUZ
 tKiLwI07HWkC0Jfcbst1sYVfTSX/aNoKEMnicWd1yyewsBsG2IHCInZeysb0hcCoDOhsM0VHWZ4
 Ey9P00q0lDJMdzrusxA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1956d7 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=ewWVJuhxEyt0jBo2YUoA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: kygrH9-9wA19cYVInyPY7tInvdhv8XVd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX2dNYXzYIK3Ym
 h5g2tO7kPgC3i5kRKA8j8rcZL9oV98vUx7JgxiDE7L7VjK5EZuISODN06nY4b4OhI75ONGPCizM
 gqjeryRHVs5kXk9+FsPXmzwy4xjcj/g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

While working on fine grained sync_state support for genpd I stumbled over a
couple of related problems around how the driver core manages the devices and
the corresponding lists for sync_state. This series addresses there problems.

More details are available in the commit messages.

Kind regards
Ulf Hansson


Ulf Hansson (2):
  driver core: Fix race between sync_list flush and driver cleanup
  driver core: Fix use-after-free for devs in the deferred_sync list

 drivers/base/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.43.0
