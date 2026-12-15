Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329298;
	b=5S1S3sDt8Mc0cUedOcqbPJ1TdWH0XxFbRbT9wVc9IivjKrQnqe8Nl9RNP9xLdE7Nc1dn
	 ZN8mgIAIifR7EL6hAW3qSEBBRcUxxn4mG/H+5dHNlh2xpwMtQSe2Bkqgf958vWKBPEU28
	 xx5TYojg8vsVMAjKiRxAFWJ9LCGPrCQhUYxXDOPnEfrSVwpORgOGWzoUUn8zLpSfhdjEm
	 zl8PMxoB7c3FPnu6cYenLDbkwZNlTsGzbs8zuEC7jPFqGkVoSE3lkYvOtxYm+nV7UtJU7
	 IaoJ15qJReALC1VLErC6yrLnLDVBGZJASd0rIEWDp8U3BDDQR76CImP8b1Lu8WjE9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
	b=0nGQ1aYKNB4hfo9qdPoiUHPE/YoDOOo9NjPnjNQL7gx25Uq1ib+N6UAlikozqNAdgDtp
	 zQFxoWTKpHMR5Q22hzoLsFbcwkhRphIeaV+27jkk1N+kgoYnmAYNslXBwb7wI8bMNPxbf
	 0nKDakyokUgwiYt6hv3CoNam6zjpmFCqZIElayncjod7nzvgAhZcqXYH5nsyfkiPjHj93
	 gT676TVu28oYGHV+KLByFIGl4EsB19Wb+Ml4vKhEMurB4GgUKzS0IgZgbFVAs5NR4hdBk
	 vfCqeapn4ViymvyuPd8bPqSoTTTbblk+VsA3NPsdhn8S7aenGaVmNEyVd2GZePbqbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YY4mDot+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E5A606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E5A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IN9fbS1Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YY4mDot+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2eF2433937
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:08:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=; b=IN9fbS1Z9AO356av
	kRVOZzT/m5XUad6R8vePQAiVkvmdd6H7N7RDwjoWpJk0Gx4pluW1YXB4/MntBpYI
	Di+t6h8NedS9m3C/saK/NtoFOrdSj0Yl9in7obyBtstSBIx/6Wl69D+HNGYKKsSG
	H1lKJz8DnR0xh46bHO12FvwVB2LkcyXOIHvD3TGbm5pPQ5h4bjMnt+AEJiJiQUAz
	tyyXYRhAb2FWak+BcriR0sl2MeKpdAGqZUGk6pqTln+/W99Ex7LJwH6XP3LF4cA9
	xpECqsKmsyHwXXhUy2ILPme+ioex8JERuP/Unc4bj/b+rmwOTk0BUeJv+fIRSYUa
	KxU16A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0qdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:08:16 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so9040126d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329296; x=1797934096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=YY4mDot+BzyAehGckEdJSOi0AXfAtFRdfb2bLDKY73mqpyVJ5rUq5tYLHpf9t/3K2g
         Bb7ykHdL3wAEVktte7jTcU+iK3w5w9QYD8x85r9omOJ+BWbMvDwxi9edB3lvtzhTz6KI
         eB98EnJtgP4lCBTQyPUt5+EZMtofHKF6jwvIlpU0LwlON5uRDAx19ApI5S9toI/ePTqe
         +UePiStmyY+nwuqPvFow5J8cNTEVMh8NJHTMVCBLah21EZ2mptqKfde6MTEFQgYvrmyO
         Ccs+9gDDMNUAMMO4I+Cf7ddJOAA4R/kt/fbQh/MU8WBOt2rnFDW70ru9C+zjwk2WTucT
         37dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329296; x=1797934096;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8OMg8/gIb9hI4dWJCdvtaBIp8GIbXivorPJgVchTX4=;
        b=TC8bG1I27pSDMlloSSAYR/M7zVadgnLBsIY/q1ojz+goO0dm/POCDJgGXyT8+Q6aHB
         +ahQMQ+t1f7+H1JpFECRukqFlRrMG7BCnVbry659JnZj7wxapCW2kYfXMyF7ARINnwPz
         SgAD/cCIjeMgYp205U4JnJRpzEDJHR95vu2H6pQ4+bLvXD62id8G2u9g4KJqs1kvbDt/
         X2if34q8sdQSkraXJI+iO0BONoplVGsKIAdxSPQUOT4nA4h3BSi9cjmdnrHIjfDoetK4
         1OgS/6wHIO8iEFP0G99vufA7A384+0hcbFZumlxK75yaGTUq8GrJ+iSUYdE5EB/MYadg
         LAIg==
X-Forwarded-Encrypted: i=1; AL+hErGyhaJInhftIKttjap3jaJZCkhFaZmAxaz8Drsaima4DKOGT0YYziT/T5BY1807b7qPwsYye12JlJVle5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QIRMZhukpSko5UHRfhzULnIgVJJi2AFg6kvDR01xB3qHKX4Kw
	I35S0rZURsldfBvu+f7Z6BHBRimoO+MniDrhL8adTPAki462W4YAtnvACfI6bDaaR3MSf93gDR/
	40auW2boGUj2bFPwwnGH+nWa5A9kB9hY8v1/GaJyOrgpb9VlXRzqcXxdo2f67y6Q6a4w=
X-Gm-Gg: AZFdTZekWi9dkRVGrv+UKpwF25t04oEgOZqsMePDpEVq+aCnuMQi7oWP5QjSlj8tprI
	GJhoXA1+ceBFJtjhJBFDlSNj60CrgR52T531Nr5hBHge4QrMW0uYgNY8ZlUHFtrI5ZiEq/X9LTn
	Tiuu56ziS6dY4P3iE5CEMifHlIjCuvlnUVEmaxM+Fw3HYVtJMaY9wzaDLRxR0lc0UAKy5EXd9dz
	LdIrBzr0zRphs/i8TuQfzuh/oN1ZlnJ93nLvS7TnmGaqiDL7i4SjN71z2zFZIIxZjKctwIHWh2q
	hgIOZEAThxk/l5ESS4JeUzh/I5PIXrQcniL8B7okC0A8veOLWxa2mpkmRIcxKtBl/1WgNg+9NPw
	hA91K41LiIhR1Ldm2nDjhxjBPtxPTqb5ikufJMb9UERF92Ug+ud3rp+fn+pStbLWrr9MB5wN985
	GiFOcHFPfeeQ0MSYYRJEjkC2yNc+A/q+DM6xCXspccZu9AVxr0Fw5E/LEDgOIGHJDLcvg0FYZD
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873291cf.14.1797329295531;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:560:2227:b28a with SMTP id d75a77b69052e-5602227b65cmr107873121cf.14.1797329295151;
        Tue, 15 Dec 2026 02:08:15 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm37370035e9.4.2026.12.15.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:08:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Ziheng Wei <zihengw03@163.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Tue, 15 Dec 2026 11:08:12 +0100
Message-ID: <179732929028.28594.16176126729107519432.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132554.227855-1-zihengw03@163.com>
References: <20261214132554.227855-1-zihengw03@163.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXy6SOpzdJ5P2l
 slBvTaXzu0TEx+3x/vI1+ODk2fy3KWC3tH1XMDlRf8dW8ZCC3uOhp7yCwYIeKiJn5RhJWLyZScO
 Z9xfvSgv6kpblqIBI6A1QwB6SVrgChM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211190 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=n_zvBqYVOmfeBzSgKksA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 2Lxml1uCm_JRPDdLC4bd7uAlkm6OzU3p
X-Proofpoint-GUID: 2Lxml1uCm_JRPDdLC4bd7uAlkm6OzU3p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX0ts1P8eRjyFB
 sEdwZT+/OO2BfobXD12Zkwerqh4ICSc4vovS+n3nA6JtvLdbQkSWdS4bYBcXdmrz8AeV53DXKDH
 FA/pqAu2U/zqOffVCXIjtVAlI4nqRtrGP7v/h1S0G6POEfjiaz5AJ3impb0PwtJLFy4FvlGjR/h
 Ys23Kacp4eYt+Yl8vqxKuwgQqbBOKWL9oDDIwJndzUAySasD3GHVpCR337ru15SbkxzxyuwR4cK
 XXXGGIm5DlLpWIDa1wg/jgwM/iv8QMHmWJDno3cFCPItDfrV+7FBxSUi1pNXXuY6xVVCj5KX4hC
 0iY5Gld8Yo+LzHCIvnDAq4VLmJURcvtqg1Xl60K2zo7kmb23iIphuSfw1Rf8CQ3PuSyghWRxBYl
 bubETKCe1kLn+BdBsuomG9VWtvt+mbcyu7C3wsrn+4s1QOjfpylNEuXj1IjEt3uMJueZLSaewOK
 4gmFteFozNnzmkAoXbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040


On Mon, 14 Dec 2026 21:25:54 +0800, Ziheng Wei wrote:
> nmk_gpio_dbg_show_one() duplicates the GPIO line label using
> gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
> never frees it on any return path. Repeatedly reading the debugfs GPIO
> file leaks memory on every requested line.
> 
> Use __free(kfree) on label so the duplicated string is released on both
> the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
> already included and the kfree cleanup handler safely handles
> IS_ERR_OR_NULL().
> 
> [...]

Applied, thanks!

[1/1] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
      https://git.kernel.org/brgl/c/567d998a3ecad398fdc3c2d9bdc9d2afdbd01379

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
