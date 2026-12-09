Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828944;
	b=Ky+ySQhwR4szGtzqeIgy62QQpQt4gxqPBnY12bxG5a5OlfS3jVqmGgAD5DqpNuzoaNOX
	 b5kd5B39P1K+vEoXIlhOpimc011knv9zUbUjnP5ifEqoINaOJE3ikq5tpPYdIwz3aR5Ok
	 4YdoLkSGcoMRNJ9DffV0BLHDNkM2qrqb3gVOH3ISi3a4gBzcgnri1zSEzzYyyHe4RsThO
	 yCPi9yDdpvPvwcJSxFubblMq6px3BtKVpkERBiKw32iCKtQjaOfa4yL15nqqzcJH692xd
	 a0xxx7URzhsvyVNNUMbaO4KMVgxpPWk5frEbIRhFl87g7lYazUGHvOdnxOg+Yai0Wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
	b=Kzh/32SW4VNpCjuUZtzALrY/BtJdCs4g+1lis8WW65l0qKf/rUa4s2sBCbMEGBBK51RH
	 sdu6Sk4WvbFC0aK/+Ut70qmEqWQOZE7AOxJsWXBr5mlwaThKol97/ONApTkE4aLgfRvr7
	 /jXTVVpybhUg4BlqqzHpIROcDF1JvAs61VITVqsPCAE5Tu4QVIpUM2hb+NYt4AcB5HKoa
	 0Qqr5nCLsw9343K4lYTg5copNEoJ5BRYElN8Z1XRQkQJXf3mZ4fDUfGwFun7O4ZVRmdfC
	 AASDBd5VG+LIaEOmuzS7Nohi9dLJ051RV9Cez7tEvVBgZo6FpoLjXYMRaprxNfUDwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52155606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52155606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmk72234455
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=; b=a1AKzutNk28G8IWI
	5vPapqxtxi4LMgyH6IUJv5pyZhfUT2FiUcxNljKOHPEYgUCCXRtGNVfF9KZvaYpB
	tdNHPizD6GefrJwsxEOYE4ICe0bGoVZRfbhA9bCg1Zc8J9/sUC+ml2NDKoprGhiG
	tyZQxyd/VypEUi9eXxfyG9pra4jgUk7Uafg7iltgQ6F8vCKORYiIxAPD5f3zX0nO
	IpU0EzJSrbY3ej3aTb1x6oloOIO5SLnmzW539zcT+5Y6tkVQtpLfqz/5cFZbU8S+
	G229QpFE9qjJfCDM/nWbaYqTFawqZZXUT3+dPj1qG2j4mWJ4NlRJezCy20jGFo5h
	zABUVA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:02 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0f1c06332so16562517b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828942; x=1797433742; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=Onh8Hrnyxum3yIPWK7SAUyCS46uqPL5JPJ8h5ultyHacf7yiwExxg1GRWlxXefKw1S
         IKTKn9OayhoEgEI5ep9n6eqa5ZUJp73W4aITIU2/xFUjzEW47Q43pqmuq0GXWrA7/+4F
         nPkZeUgJKIykIKafKoY1jmUcW4IavgdDCJM8XERtzgTkY+bTredKsIybci2crxXrAZ9H
         eG0C/iTlWzQDuERtmQjkMf52sQTp+7LNwxBT3AQoJWkfyU28B6aD93P7EgHGaCV4BNAl
         Ysg8PGfNo2gsn+5zbFRy9ELAFGRAiTiAZOVj1ED7Y+gbAucu19Dj5J0cw2ofD6ebT3Nm
         uc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828942; x=1797433742;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=b0N385B5GA1MO081mNR+MaM8DhtaaZ9XXNIcoEK7KlJWcSnzk+9u16MX6b96+pluV6
         1kOsC6ZogSvzq7Pj04+mB4SiU6fZNR+BwUBqH8rt/vL0h7R9Qa1z++h8HcxpPv08CSFM
         0XOzBfs45Od5DR9kGmVIPZeJARNgX7Pm+lC70C34BLyxElf8bOOF/2VKt4is7UulwAg8
         xF4v8/kTucA1uNmuhc+Y5xOQI7HbNi5RdqdhiV5NZDLmQHaZarATm6CBxHNdoVB6g3P4
         99NpI3VXdYCZI6ZgrY0bkSqiYTjlI/7+fERkeWiJK7nnWO8Qx149oZOXiAeSvpR+OsQ6
         wuUQ==
X-Forwarded-Encrypted: i=1; AL+hErH/HNe09kobJwx/hbSp62cSetwyee2QeFuHHWc1DCrRpcAGcA2trget5SH8N6dCXZDqv1YVXgNzOBFskBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mKnWzKNnhwB0cUUu6HUbcO3V3SxLCPKII1vyEvsVYfdB7YLX/
	NhEsenjT0SpsUt2NEsIpLpywQb4m+6oWBLiD5Uxs+pX1OWim7zcG3zjyXXsMXHtwEaUwhb1Wk6G
	2U4dFNboc1zl3c7OdEWuHOTeQUCe4NJ6TJDALj/oSb2ghLlFUTan3qDJepTzLtpzh6S0=
X-Gm-Gg: AZFdTZcc9RXL2GgO93Dh7RLnrqJVO0cunDTFCpg7+4FLPm1IRzykS9FxiTH7C52Jmp0
	L53MEttTk8bXmgdIlvLHofNRJNSg9J0gmWnzCAdUUHRywRiXK645PC8HmIgIdMRIWT7YLzNupVr
	gn8mAxg80jByZ3OUMRkEe6Vo62GdnQUlFG6VXMKuYexAuI7so5oJxJpiN+O+++tNbSXR7GZwvqu
	IqTr0gnPHFak10JSPik3T++S5MF9d9lkzod99VCmw+BoHDTNdxE2vWiV82EOt5Yho001dmweKUO
	PnZ3V+NmBqf6nG+ApXx1tmtnrrT1rRhVrNtXybKSQ7+Dh/nYisdcxX6XdRQLb44KGbimHx3wgqm
	sLqb8XxBjNxRxAojdfOXBM0ZA4p5BoFWg451h/xc6SH4T2X++/NmJL8q42mRsDblwCnFTpUDGnA
	BSq6S+IlP6lfhEDtsX2FRf8ZAe3XMcRw0OXFCSSiJdWqy7YX1V2bN+XFC90A4ZHOU=
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405547d50.55.1796828941547;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405530d50.55.1796828941103;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:36 +0100
Subject: [PATCH v25 04/11] crypto: qce - Cancel work on device detach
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-4-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1991;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uehExm3m0QCMYWDijiTQOE3pDGT9F/lyxwmdWqryqno=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78z2dEjubpzGK5oFFtdihzpK04fzkL5n/2J
 Y50wkqucO+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w653D/9TiZuYVvkjGMkBm4Kopc9BvIp1R+yyT8QvWitOe2DMO7rKduygDEGFqqRYaCtTH7GIhR2
 vDdhIQfOX3ssI2d0XG/ydMbl1FEnSBcyuaoY9vjZLiYg18Dzy9wkW+BTSpmHsM0UXa0LuUEq1rV
 8zoq+mIwr2wxjF6luk5VPuvzH+8h9Az4aGxrWzmnyW63NFE9yZq8HN1BSJyAgSb6jaD8PZzYcQE
 WRDzqo7amTk1y6jsl2RwK5JYUembZB3J10iZGB/hXWakWy/z0B7D9i4tt0Y+eSui9GTVyEM+Loy
 uf57iP6nVvArp2uQivKcCMryeuAm0mXYlZ4wVm3Gn9Yib3RiwAkiH3T8xc8mx/H8Oy+idABL8Vi
 EON+aHXo8y9Wr3IbrbRh6qfOXXY39HMQnHw6llcvuK6H08LSFtncQnGxQF6xIVT3FCy7gDnuptE
 4Vmn9gaIMmj5J8rRmYd1JkwRSLhpV2CMgssDLqwhu8ykZXFc6GxbAGPVY7L2BS11yFhyuy9fhCP
 KtAPWSxcaQ8JzOsZSExD5WgMJtS67cewaBK30PjtcQFFnRk8NvEyGxO9wzXw7eyPXB1amaCg0cI
 OyPfvdbIhFlfwDPAS1atCORmyN+9pqfrdfL7qeuO9g4KB5rKUZ8JndKq4tJTx3PPCg6wm4cqE1/
 a/tYSMS6dJXKACQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: GX1E2OlGK_eQPiFEAUd-A-rATO3RFgJw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzGrJD71P9H02
 LP+qWx5LjSewZtZPlHa8vk0d2sAU68iGVy21xXPBXGoMzyYPScA+XJ3eofHNHeaBWw75hA3pM4Q
 DNeZdRvoFnlfdLQd+exfOoxTDJTDipI=
X-Proofpoint-GUID: GX1E2OlGK_eQPiFEAUd-A-rATO3RFgJw
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f0e cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fKextUg1AYsGx-7qMEgA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7YlwnLd+L17/
 v8QOi6akM285t55Q1lDyHlNrtvrgfCAa3p2c2vUvXv96MYkOaiB4SCvRw5mtIJnYEAgPxZt7e5o
 dnu72JLBL9kXhkN0+Npch3VYLU2g0xISY8vS5HDmcrjFSwwgb1Lx7D18rsRrgDaNO0KOwhpy+9+
 zQk8R9IuNUtIj1ZKVdSpaols4o+6zdKjb0aTweLjLwT3nh6ddQaoZUN3tp2X9zm09ePx5jfZSqr
 tfSn1NfymHzsHipVhFAhSDbNRo+hrdi5bmoq0wq82MN5w59JTkvXvM/CCepbbOiTDR/wMReJkYM
 TW+sgqjCR3NcOZqFvI+jlVGs/2cayJyu6DjRUuiax37BN2vRDMoFGsNXYWWCnWe5fh9afXsBf++
 nYwp5mJJ99gnVGMb2ohArq7g73tNGOgQd963JG4kh6m0hVqx7MdE6rv+7m7z7q1a+2H4GryrS7E
 iqeGUVjXgfyDiZy+bdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The workqueue is setup in probe() but never cancelled on error or in
remove(). Set up a devres action to clean it up. It must run before the
mutex, the DMA channels and buffers are released as the work uses all of
them. Disable the work before terminating the DMA transfers so that a
late DMA callback can't queue it again.

Fixes: eb7986e5e14d ("crypto: qce - convert tasklet to workqueue")
Closes: https://sashiko.dev/#/patchset/20260427-qcom-qce-cmd-descr-v16-0-945fd1cafbbc%40oss.qualcomm.com?part=7
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index e35027093baa6d5eeb3656a97f84d9553114b74a..be697ff466b7d366c9f6ae83220463a2bc43994e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -203,6 +203,19 @@ static int qce_check_version(struct qce_device *qce)
 	return 0;
 }
 
+static void qce_quiesce(void *data)
+{
+	struct qce_device *qce = data;
+
+	/*
+	 * Disable the work first so that DMA callbacks running until the
+	 * channels are terminated can't queue it again.
+	 */
+	disable_work_sync(&qce->done_work);
+	dmaengine_terminate_sync(qce->dma.txchan);
+	dmaengine_terminate_sync(qce->dma.rxchan);
+}
+
 static void qce_put_parent_module(void *data)
 {
 	module_put(data);
@@ -290,7 +303,15 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	/*
+	 * Must run before the mutex, the DMA channels and buffers are released
+	 * as the work uses all of them.
+	 */
 	INIT_WORK(&qce->done_work, qce_req_done_work);
+	ret = devm_add_action_or_reset(dev, qce_quiesce, qce);
+	if (ret)
+		return ret;
+
 	crypto_init_queue(&qce->queue, QCE_QUEUE_LENGTH);
 
 	qce->async_req_enqueue = qce_async_request_enqueue;

-- 
2.47.3

