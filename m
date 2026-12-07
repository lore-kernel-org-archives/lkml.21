Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660253;
	b=Q44rm0KCq+ObbccVdsiyEMhvQUR9nObO3NXvJ5jgipDURIvioSEz6H7gjnb6BT8AtRhi
	 VJuoRhCo56KZdIyG1Qz8T14RZzMF2yhkCmUok5vkRB5wq9Y8KIQXAoiPswMW156bF4/Tm
	 mz6H8r4Nm5wKn8pptreLy7IwqhIFopywX9stuHQGJWbUP586bsplUnTEgctCXBQ6VOx0q
	 MIQLjmSApLlJ+YFVdTjAYY66KbpRTkl9pQ21GRgzBwqH36yX6rcMUWud6jxTNiC+pPCEZ
	 K7mW4GYGb6bdGOeD0Ddq+dc+5AflPsyGNz2fUzCEQJAA8CwjR74yd61Vjy6s7LiSR4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
	b=p6XTDfh/rODKXcVfqChEuD19q5QSwKCd70uPUEsy1+ohNGVomoi3nbm425Nevx5loJZA
	 RuMPSmsvO+XBtkfXqNGNoJaDtyVln+NvT4RJN8HYTzlTEFSqyFrQQQvSMsIA68ZYa9bD0
	 UB/WLcD80PZRZ8V+Oa4RA6vWebcPDiEXMzO135nuWzDYR8ixYFrVAFqV/4Oll5UTE55IT
	 Fb5/4/Xhg9Cta0E+7mn64P2Arwtg6Fcwjj7ZMN2c5DgE9erkJtNAatQrUqNU3jAEyh4lH
	 9cVOF7IrjajS5+/YDBSE7X57JUb13x+Z946rXcxD1B251EtWcrycBMjFdhH2C1SydCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAfoGWVv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EC4606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EC4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAfoGWVv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVbv7652580
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 16:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=; b=hH3NNMNrX0JW6aJc
	xLHKEMhECE1tEYZMb9ss74CUaffjOfT32whhyWsmmuQrQ7K6xyA2NEjTzS0TbOaS
	DHJi3LlOhWe2f3ES+XXm9gn0U7DUYLZHBy42L+6lInlT7gHc1uqeckZaUybM2dKV
	sKQKVULfX2OvuRx9gGW2FdbuOvESvlsDK7u1WsleuZ5yyheNPMKN9aVNgLRsNDY1
	243GbvJ+HbVSBS/fr6rT/NiKBBZhxe0zg8ZIP4KF1a8XKG/QYVjugX2vIafiDZxu
	MoU8BQkp3EwzElIp7nR8fxUEPzcnNJNI94L+bISeG1yMxr6el+YNDO2xELSIyX6m
	hyzMQw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt1j39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:17:31 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b50256700cso45295007b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660251; x=1797265051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=IAfoGWVv/L1RYcbaWvpUmwhYavRqim3YCxlIhTm4so3Av+oxBDHUYkb4Tqw2YAPxzR
         TuMU9BKuJB5AuZjjeD9P5QXVU+2iDs2cFhcTBmIQ4FbfNsXAc/rrkmafz74agLF5Dsgs
         EW/yzlcscoyduTBncm3H507X0FChE2xQcKJeL9x8mmmKfPdDAQJlFr41mhnvfZIkC5cd
         48mueDwX7YyXzvgcqqC8M8tOKc6z5YRz6uccRvxEjJD8jw8GAyCkOzAPITo/XhFDe6R1
         KFFdxaLFOMCXRvBjketALatO18qVcSsDB3QJ5FlPo8W0E8teXOwWx6tghtX0aKdPUGhK
         5L0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660251; x=1797265051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=DAy6YvlsYPt+A51DsH7oYzbTX/M5U5v6kDkHkpArJNmgjqTHk/RcoyFDdQPf/nX744
         jXvniYujIWAmK76ChA1XLyVtrDFb+VoXErjLhpUsO+j6PsGXu6qosE30IU40zgKmTT6P
         /qOkGpkm2RgBjhXIeIJb+EAGudSoHQ49YXbEoe0nQRqWw/Jr3UvzYeskAY7yuydCvT/S
         b4DvhuPeaOx3JRKmtwfqXYHNFD4WlAlGkVNVX3TduOo5osrD1tZd00xg4t5XcMfi8mQm
         ZsQ7Azsfyr3JfI11xMVijQBKAxyorOzdus9dtulnqG4dTVxHAuAGyt8aRfbWpjHeBnwO
         9stQ==
X-Forwarded-Encrypted: i=1; AL+hErEHi7+hfpm5H2osHWTjP4j2ZNkOgZPj0IHulOrudXSsTiP/qfkyNT0A4D5w5mSjgcj9JfBJHp6h7Vndslg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhTEtWp0TkgxpRPpplYKDpt74p+uW2lUmua6YeOB8swVFmFxvR
	wk83ZqDaU6o19OdIsPKOFnpgpI7kepHBW/5igc447ixF53joKcj4HZFVIWUi0u/5Y4Q+qJS+UCJ
	jhOZE0cqig9XHqpm4LvUaNTuSFG63SYWcQghFH5mjcMzDB92rytRSe/Rdcm1LqnU+hZg=
X-Gm-Gg: AZFdTZfb1jkQz7KPOvcjv5TNFuhVWmvu8K96ykNuErSWcQGnLbvyrMbyH1UHxphrRHg
	OBIOwmePaJKIFGFNcxxKwjYAOuiA7dJb+xoiqPvZn8UKM+1OndqDxrhkz91sIh8B7XdMI5dLQG+
	QuNmS0s7K+jG/fWiCiVPMkaaHsVGAuTlaOO04g6r6isY/56484F4tOXSlP6r7/jvQszlI+cFlDf
	0thVvQBvfyek0CWeh09T3g0LMw6hycGE8KwUxGlr2pkImT0oRHEoAFzIbT7rY7buVnIzQXnmrvV
	rooY3kriCczrQ7kUpsqscSrjDJUrZxxq65tG5pUXx0lg5IYRmS8uOlpc838oyI0dwEtKOZbzXlF
	98fgYG2BCNm3BB75Ry0N28TcssrdN389RqTj76F3P6aSJPAxD5+7RM68=
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501479d50.159.1796660250389;
        Mon, 07 Dec 2026 08:17:30 -0800 (PST)
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501460d50.159.1796660249765;
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC 1/2] remoteproc: qcom: pas: Add a detach callback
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
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-1-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1996;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pjXK0fxAkwxD6/ohGrW60+1dcPxRc/cOZsm96zxhC0c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwU++jj2jBUAEzD8jFoFtMhQwNC89wD/zdul
 Zfd66StzmeJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFAAKCRAbX0TJAJUV
 Vh2NEACzKRWIMgxDUpJtJ6k12kxyZUKUwxBBpJgeC55IIgyO4o4JKtMRnp9hihoTFzZ05Dyl19v
 R8foi8PYGoe+iJniOuZXcTSGMz2oS1KEUeS7Ktww0a7MhuDeh9TqF5MQNkWBRV6rPdO+6LI2HBa
 kaK9w/l+8SXdEjE1OtjOfgbHkVguRaZ8PtiGduAS1dCXotDsbduZIF+EvNDdAIM8IuNzeVbQSoz
 yw7vwBtRQjxTBNgZu0HJ+H4xoFZ9hMWrEZrmLwrLBJ4yd8GMSjfJrppOFStwolMpATb46k75qIz
 Eh8adwHpYgfs5iSqMnYM6trikwcrCUkooICqgTI2u6xLqT/FXERGkVEhYWfPM/rPIZLP7wUCQQw
 FpVmxAveKwUZSG9Genc1kyKfWE77geEx0Z6bdfbpryLit3sFRPG3sOTT98Dpvqia/7vX8ilNJTc
 pE3a1gob1kqjR0Qt1HCaq7UCoFXkLmv9dqCQ1ewTRaFLwfhsYDQgqNTzVWjD3MOkxUgt+5IQXvd
 4f13s83j5MENbqJPtKtppxY6tB683E+Iq45kQCWrf/L5SKpOgVRJzrqYCcA7yqOZoDba4GDRwzG
 c1neOBQUd6n758wca3pD7xZ5CFdlHNqFDO3dzHR3J4lqKSDpDJRku2baOPLRq4RYJEO2VxlkumU
 m+jtX6PCQ3/smmg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXzxG5+m1dasL8
 SnZvjwEMOatpPIWoMD9EsTxVv4c9Yfe1mvkolgPbciQvGNBNfh9oippkVK5v6IOXI8qhxPHfHmm
 6mWyXmB2efi69EL9RcbDWIs1nElJQGY=
X-Proofpoint-GUID: HEWmkhhIGzoWXuKhCgEvDtoFHH5Cx9rX
X-Proofpoint-ORIG-GUID: HEWmkhhIGzoWXuKhCgEvDtoFHH5Cx9rX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX8apGPSG6uNSq
 8rTtEZBl3+NYxJ4UYZ7ajoQcz8XSFksCV2iEMLSHHgCm0qA04WzE53hyWGZEsbsYD6IrAmwXPyX
 evUafso02xZ2gwWsEpob+dHe5h/H0QVznhreONjAGdLq9JOnfVX/QF7yajX2DpUo1oiHP76TbxB
 K86MYwLK7XIBg0eXQ/3Ly5Rw58f7Jh95EyzgVMMRVVmWLRZoKPrPQBNMwWOoeh6ej9RXNYFHdrv
 1Fn8i422yBJ9nVpwYZcdI1rfzZfF63KElJuwF8TUdddq0MmWCofXT+5PuwVaooV4+zUMt+tHjnx
 w6DTkT10D7rx/sMx1JbNjzEaBedqGnm3U6IJP0NOpLpOs0iOXhowjQaB0VKmwQYm2wcf4XwVVYe
 tBUsxAGDqo46zjEmzFniMu5/3jF6kfpP2UnY2KKYBaxAJ9ZjEkEUYfX29fE5OWnqQikgciKUWpG
 YOpRB8ZSq1EkwwbeFAw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16dc1b cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7z6prjMRDAWq1reYcX4A:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

The remote processors the bootloader has started, like the SoCCP on
Glymur, are attached to at probe, but there is no way to let go of them
again without stopping them, which needs firmware the kernel may not
have.

Add a detach callback. The remote processor keeps running, only the
watchdog and fatal interrupts must no longer be treated as a crash of a
processor we are attached to.

Note that a remote processor does not reset its end of the GLINK
transport on a detach, so attaching to it again only works after it has
been restarted, for example after a power cycle.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..b29ba49bc93e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -606,6 +606,20 @@ static int qcom_pas_attach(struct rproc *rproc)
 	return ret;
 }
 
+static int qcom_pas_detach(struct rproc *rproc)
+{
+	struct qcom_pas *pas = rproc->priv;
+
+	/*
+	 * Nothing to tell the remote processor, it keeps running. Just make
+	 * sure its watchdog and fatal interrupts are no longer treated as a
+	 * crash of a processor we are attached to.
+	 */
+	pas->q6v5.running = false;
+
+	return 0;
+}
+
 static void qcom_pas_coredump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -628,6 +642,7 @@ static const struct rproc_ops qcom_pas_ops = {
 	.load = qcom_pas_load,
 	.panic = qcom_pas_panic,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 	.coredump = qcom_pas_coredump,
 };
 
@@ -641,6 +656,7 @@ static const struct rproc_ops qcom_pas_minidump_ops = {
 	.panic = qcom_pas_panic,
 	.coredump = qcom_pas_minidump,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 };
 
 static int qcom_pas_init_clock(struct qcom_pas *pas)

-- 
2.54.0

