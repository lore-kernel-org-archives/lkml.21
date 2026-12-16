Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408230;
	b=qe1P8MoQzQf1L+A4Z7rJkRc3bVCVQdvfFwzda/T13pMxpL1J6woBQYxOncVhhJwPpoF+
	 t9W9pMQgM3LdhzPzMT1EQLoNzqrUTr2GPy9c2+ipNr4IlYfR6Bj0t0+cQgnPE8rw9Sk42
	 iOZnvv3zrIyiPh2RE5TBCUdk5dYZxFMkzr/9+i46uzXaMPL2kFBTtBAezTlTmzPGEFJ/V
	 IB7RVrxkQ8SLpg4tln+DmK8fFIPLBFiNCw6KYI7T2+O2LOxC2WOB+OrFsw28+dkBzFctF
	 F8Sb5IKkqWpjNOtlEM4nKL+JptNZfN4Csg0be2ayxRkBdcLc1nBjFIBd3Pqwye/G7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
	b=tb8B3n+JIEHviUoJazvuPe5lawFbmLddBxwWVhOCiP3vo+3LNUe+5feU9wkScg3+kq4t
	 R6dRd16ZdyJBu5m/Ehy7Xr13nr2+5ANfAhtahKIV8m0FHLyPRuGOw2Lr2sAI53huWS9en
	 hi9CQxwA+F7IOQR8cUt2bRU6Q9AYvq0UxuEKXL2zDvlQkg6dJdL4fV4pKKKCtPhGebS9+
	 /2Wh4IZusNwpsU+lAQuh9nBuMGuFKht19bQFeV29/oYYamt5BOkuS7iWVxYFhocXuGkGH
	 DpXQNWWiKei0NF3dtDyHHdfAaVuX6v1g6NVseNiE3wPYxS8ZXGHuPL3TVgOOCtsVw0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6C4606A692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6C4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rDlV105664
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UnvI5gRP6W5
	+mOM3togEdPtEBHaybySo2wCE5nU7Xco=; b=FZnoenB0SCTdDiQDNoSBQN1PA75
	OCDku3qCEjNvo6JF8L3YL4Cf+zF3RSOZePIomCUqR1lHmwtaegh/wwTvUS8DM7E4
	hov2THMhvRqxjwTfKQ4KhOmEqnCN6wYWejCtkTFgCW4AIm3blRLgI7Eg0SfxZ3aK
	ELxX3kEfbT9qlIIWxHkNaAVILtnLntRuJeXkGX/3SLdhheFrm3D2oCFpW5Gihybb
	s/X/oW+kmtB0YLKjCvEyZkARBvpT0riXJli1A2xZh5pdP1NpkpAljvECP/2dUhwQ
	JTj1Xh2xdWbV4cCClr8wOfZHtlzFJyWjN31pxmLjI6EU1dUB9J7axJJ/3Cw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rgrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7b206156cc6so1134930137.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408228; x=1798013028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=aya6uq9L9KXyApheskC/0A02rp3BFh7jQ6wIs0RIPFM5tBdg6TwuW7n2yMG8sxS0az
         +FSHh6ojyVx8ghNuT8+r+VKUcgnUGkCBilY1yaZNAHZmbm+Mm7bgQ+IuvH+nsggCJNhY
         e0Ib/tg045Y10cp6ZAVgdKeNHg/L7kkvmdITny8UNxKm3j0DGo1pmvrlBJxnC7iv6ler
         SYRX+QDXHqbVEMT5TGRW7qkgGrp2HdHfMEhLI/aE4W9WaBSHT/9WXRndksnYxRut1Qng
         FEg4iO/wQ76EBmYEFyNzgJ1sdcd45dSUL6zzijO+sJAGYgywi1eQOMfAqzbjAWEBVVdO
         VHqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408228; x=1798013028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=GHDlHpRcqO8fObw59SD8ecfMTwvVKn7nK3jfNZxrlR39Gxe46xADi1O6LNo3e/7bXL
         5dGfHswy8ODHZSPH3G6fmhbHQn/IZcWOUPNtPkgz8QLGNTwKBKbQcekikRQNsCU8DPef
         Z1/cK+ebCWOq9HK1zjv37TIL9TLYML7E3G4DgtTHsZRZNeB2WIBYa4XTie2WyGeDItWX
         EAkZRsy2AYb+rlTRcrt2UAOXyJhfzpAyRUaTDTt7+Vwcq93YA0xCrHAuX8UyQSJ0+GAg
         Qtru64r2nDUddbNzDTJ+L34NgNOaQMTbgpPt62ht02yQAz1AWQViUjCnDgraQktevBga
         NNpg==
X-Forwarded-Encrypted: i=1; AL+hErEvGwFHLLTldrgTCNCEzveT4VPCA9IgdceLM73Gv5zVwsVx3Sa9kKjIe4hRDFjlW48CCEwOkNR1YWPhkos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFeDnT1wP/CCA6cN4pQKhXtu5+tUaCmbsK3jgczZPxQEMnoxCd
	rSUFJcX9ICk3fQuJDFKC3oVUfRA3/iNjV2X4VZUhk+MeB42TA0wgPazlX7LlfwNgjNNRcwHKoiQ
	gyPzWS9OrIaeIXnjq3uOaRSnI2o8U4VMYGrnSZ/8Hs8pX+p8h910Zn7P4ZmfZbngrjyg=
X-Gm-Gg: AZFdTZdafwR7ymI0Ge+3+VrrjnUIbigvdPInSQFv5xaIz9KnavFkoDWr9fwAc59NORD
	lbcY/gCmAiW2bRhXH3X/Ox5x34JicQYZkeA2LRowkeekB7guMIXt6RlbUh7aS99BIKWGIlAoOJR
	X5bf2QdnOPKAya0TkXzWEf4oZScFpFgOVZ9U2CK2lgoBpsw9XCNHlGQe1sK4LbLdJ/lWI/ojpSI
	hINqVdGvuWx4xAhaYG6X7p7wW7hjxv/jOLQ+IBJZ7dFdt0986gW/bQZVnL1CUc2+7MrTe4clNfW
	RJR2oCR61iMZudSG4URuNdkIxrpXkjYqEgBjZtJZeX4uR4hR4DKT3V8ARLWBw35AVsZ/v/VxamL
	4xStxSreQ4p/vf+pqQw2m1wD5YfpeAP3L1U+Wt4vl8XPJop0Xj5OA8R1b4fafdTkbXYD5SCiwDK
	E=
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050064137.11.1797408228132;
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050055137.11.1797408227749;
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 03/25] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Wed, 16 Dec 2026 08:03:01 +0000
Message-ID: <20261216080323.19893-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0FSwrTLRJ/+E
 PM8VE/3bZNs6rlAPrNWSdlOmamCVFfUR3SEtDazGwusv3Y+t1sjD4tLQWyDX9gBpoIPvGzY4Sw5
 kiP7P+EteL87nv3lwOU0U9svrzsr28LngkFwGP5RQ9/fL0TlXLw90qOY0WhrQVFnPTHsEGx2MT8
 bQAoHDKs/+OmMtetE1bKSh/k+nXpo3GrPuP2cuxkP604fLsTMyUu0VKu4llvVb6aUlBYpdHaUEZ
 c8O3eJPaEGn15ZRqfRGv1tBRTHTtumV0nbqjdqA9H0rDbL6SKvdx47plnD/79UBAP/XJtGO5ZT4
 eklupMmDY5RyLA9GOBliKBucFEcQtAgBYmFkPP/9HtVX255+DtBVlMOLkAUKKWhvE2yOqfvdBNR
 63ahyyn1xKoi1XqF0PS/JTx0dxIByvenGphVw4gbDAKqkqViio42y6N3HvFsPPBNp98X14SifBi
 u78ZvE/777afn6GOOsg==
X-Proofpoint-ORIG-GUID: znmPq3dxjhhrfNnr4QBjlZSOPVEIYWOR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0dwuyVW/ySma
 4TdbkWUJhSd3wvQCEdAkvk1y3TD6fbDGO7Of/fytob7G7imMwOFpez9E2DHJhWpJROJTNHRLDX9
 j/TwHgh6ESNwLPnei7ycJefJERQRMWA=
X-Proofpoint-GUID: znmPq3dxjhhrfNnr4QBjlZSOPVEIYWOR
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245e5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b6..9c61efbf1840 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

