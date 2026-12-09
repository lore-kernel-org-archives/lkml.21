Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826199;
	b=avN1Obn088Qmw7XZYix1TfOe2ybhgaQOyF/txvap1GpBnoecSH/XVCOvBpPT9VbqXbbR
	 1ALehS+JgRDpjR2LHKM5KIaktivJZt+LCbK3lyBAaEBch74svg+0Gaiozv3nLfwq2nLRn
	 y0J4nTtfW0FRFdydmvpy5j00ClqRAS4hj2GTVFaJ7VwWJbHaG1cbT+fBmBNFdvKHrvrN/
	 T61AT59EmkNumApOE+aDpWNvqSsuBR9NJ52+aAHu+++BFiSvIYnjmsYAzgyg1xWMYFFig
	 D+4Vi9cwm05CqN0k0B1F3qGI6Gnp0EskwXfb7ItIK6a/ac24LJCTJr9xA+fupEJKdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
	b=nMkAtS0yL3skLFgRS4X2gzdfHryogiBoxLPQIkb64MTLoFCqHZIFbnbxLoWhGRWe8Ng0
	 jKnPG28SAm1mwR9M3o6V2mCh/bV63cRk2CQrO0aCEhTFKITlaFnOa42xNFeOWyGPr6x6M
	 mkDHmT5mpWVio/Gmd0xPNO2ARDdq7lz9LP8PBCO5M+Ch/vA7gsRwtNsKbacQJIVC6FPFH
	 DYZ1GDvOV0T62CZ2gQCKq3UPxhT/M/uJYyJxkjY1g66z7BvyKE1lci85HlIHfTEQchQF1
	 Wv93bHtOdqk2Cdme1zDw/dS+q0k46Bsziz7dVUTYKAXBznIFcKGRY0Xi4tFkOCNzTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaciUk4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfaGxCrZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F41606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaciUk4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfaGxCrZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGWQ2019508
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=; b=EaciUk4w/cirRjL8
	pjAftcQmCd0RQINRlO1+LOoR4IJZJEQi0SXwwi0kKrrQ9DQATK8nJM1Njdbv5n2a
	0ja8vFzMCe6MDlXNEYWVHFYLXjPJXmdfaqo1LAKU9iVhYX9rHRr6qPXtTGyuWmpU
	siYuc+WrsRTcMlLiSelZ7UTdmpnFakfkkHO5rQshXk+MSVy3h3S17LA3Q3cVmT0M
	xUonvaCvvrIb/RwG1aH5Us7lmFJl2/K6OvLY+eacgby/mUuG1w/YW65lBGcR3VXX
	zaoeH9OUIgmvirNuaPMqzqv634RXx4qn+hl5RnJE95UU3CRKYIAYERSwr/l3J48w
	2yTIfg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn807v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:23:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so20025181cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826197; x=1797430997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
        b=cfaGxCrZy0xIfpJ+j/atQ3TwfWgtw5r92B4+XnNgJrhQOuor9BRAlBt6Wlnwq3+4s6
         OZ/iH9s9rs0kpu49EvXPnOQTjy9aqRH16B5p7wIFCsSvTUh9jgo1leguwIWYvJ/andTI
         yaqgxdirDhNxdA3TAU1SXhQ6I5TyR7rMgNfCB1+rOJzaB22C81oIVLZawveu3JTu5ESo
         BbOS5nfZPyNdBgErj5V0fjDdWEsZ+p46+XQIcrmjCpWeQlakgsMybh5JIxrohawN3YZw
         HITkXdkBfXTFNApW/Y9i5aYZIE+3PW9aQnV6/wiy3qvsakllTarReQnSxN6g/JeppGMt
         TT1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826197; x=1797430997;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
        b=FhLM3QeqNlssegE+jtxVBTewSonTfCdXw0OoeNlp+f/6DHOL7QmlsJfDFvRd4Lo2IZ
         IZYbGwdYUm7aOVPxZ/Ot/zr62bLt0oNDIgv+s9soWJtTckAnmi+NvgnWXcEmMy11kHv3
         fjY8ab+7HlQuy78dRnrmPg5eerr3QRcej7HfEPT2TdoLjBxadUB2/ml0jYct/kfDmBkS
         dAclzaQR6zq1mfqCZJC8kt+mzMtM2MVESMwzEWFLExABFBGmehWpROmcOhoQgK5q6ZsA
         e5/nSmONbkxfOlxzXco3xbxhVzO9K6t9tvQGtjwBJxYdktfy8DtCazKqREFUd8odkp7g
         mVyA==
X-Forwarded-Encrypted: i=1; AL+hErHAe7p9VoI57bVz0snY1Nvx8ycbHoyM8/NE1hLHtEo9ZlOBwKD+lAzN+k2H90ZiHflL1doSIeN/xTOS9dY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPLwgl7LDERwktHfbhuNp/MSB6AHmEVw8bL+LfkglDAfiPu7lU
	hK1wrkUlHpS1snb8O14GIsuejZr0K1J8FwRm36rgZ1W9IMDent+Mz5FEAh9ox7vaWdBqsg5sVGi
	9FHtqXCdKVLpJyrEdIlNnP11Z3/mm8zkzw3LHvtHCcV8pMN+brNXHuGI+rGIWpn7YdAo=
X-Gm-Gg: AZFdTZeEdO7lg9KL+8wWmjDIdT9dfyPHMPmcOmiEI5Blgmj/BjxiHBqzGTvYpEe58iY
	9ZY49MPGYxEsdG9w7cNuPep4KMDNph+Bc0w3LsneHmPnHWV8XdZGEvHKRwBWTTognAbUJz2CKAd
	3R0bUjEHiZMnKsJtTF4WVnMKSI2bYGsejW7ki3v3X2SEbTrZ54c5HS6TpE6oIZnAg+o1LATpijG
	BVsE4duUBJ6wwWzb2HwJNaPPKflgKH6gmVnYK2Oc9oYkOG3wrq1eaSFprwzsmPRTcP/I4kf4sQo
	Y1e2Gdja8qh7BRTN79UJmo6/qQ0QQGVxQa2rHA/w0T5PFDKJAHbpyjZMgm4oKjmV4k98P6w0BkX
	az5z6TMD0NiG6s1ZgisEKJQkOrLewHJ9y1ta0dKDToMQbWhsvq22laOp5PyiiA9eMueT1OUEaja
	4PjcmPI1CKFUehN4CwPpEl8W1/cgF7f19tZxdS7yK1eL7AHHAwA5lxZ+viPkwmkQ==
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr28350291cf.41.1796826196612;
        Wed, 09 Dec 2026 06:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr28349861cf.41.1796826196052;
        Wed, 09 Dec 2026 06:23:16 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm38011635e9.15.2026.12.09.06.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:23:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Hiroki Nakajima <3na7nanana@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Wed,  9 Dec 2026 15:23:13 +0100
Message-ID: <179682619041.61952.5588772937108892219.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206032608.4004905-1-3na7nanana@gmail.com>
References: <20261206032608.4004905-1-3na7nanana@gmail.com>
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
X-Proofpoint-GUID: uu6ZiE0YMCgNbkexfQvj4RHM847476O_
X-Proofpoint-ORIG-GUID: uu6ZiE0YMCgNbkexfQvj4RHM847476O_
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196455 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=S4TM6jS7IteZwYuezM0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX/qlQNEBXSUHB
 /y4HyQa0CztEdl2knq42ZHKfB/Yahia5gPSiiOiAwm1LN+VBONCq/fEIi4bu3t6wpgFbv7NQ7vC
 MdF2zPITYNtlSGp3Zd1g3Q0KAgTQ3k4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXzW4kmH9mAfeH
 CB9XD/18E7F5oCvZQ1apSLpXAu+AfkEbED4/P6wLkLdvBAhKe4C0dj+B0NY8pE+bo7wsopCVo7k
 HhKCSagyMVLwmYVKWtn/0wqp8o24E3iMJaHEzMgq/epmv4LTWBZ2PMQDjXJfXbX5YTDN93WScpz
 6KE5Tmh3vUm+SKE8PoEvnzKwom44j1jOESmyoWFa8+LMbmdJgZ31zaWOE8qk0ViV00mgKRknUkE
 dMhTotStqR8uzVrUlDb3hY6KE6XOu5JLvpaketRgu/O52b4WEmCNY4lFKfqHvHE3OfcfQPoPC5g
 FCdVbt/hr3rMtiYizdASf2poN8wVcX2jnemRZU8HCOi2yZhYTQFDaIopn22UQZwjFvvDuRNYLrp
 9asocD9jtYV5PxrfiVDj1Suwa7SjVoV8YEbUsS0HyJQqIdG2pfApAnXI/0bNncqYLEEOkBzWAjG
 jTZI9eI0OleJfAUl2bA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054


On Sun, 06 Dec 2026 12:26:08 +0900, Hiroki Nakajima wrote:
> Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
> raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
> 47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
> this over as guard(gpio_generic_lock). The plain guard leaves local
> interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
> hold the generic GPIO chip lock.
> 
> [...]

Applied, thanks!

[1/1] gpio: cadence: Restore irqsave locking for the generic chip lock
      https://git.kernel.org/brgl/c/e78236a3cada1e34587aa9bc6e31130b91827ef5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
