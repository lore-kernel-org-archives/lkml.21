Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312362;
	b=Sp3f5FNfzLvvuydnU9oGvjHROV1vEnl4i6Ao0xsjE+7ucE4Xufvr0EwzuHiORNS3sWiY
	 iq2AukhDnL2/DD6y12591IZzpm2kcEBVUW4owhkB1PHSJqV69vd0GW3BT/yx7pCK5nYSu
	 stDrUr1e5TdPZ8VTwJak2+kNXkAwycotyoI9bun6qDmyF5jclI0KoDovZmSEfYiMMA6Rn
	 VHjUqgXsygAS/dLYChOpeI3WjpUILxX25kb4J/NPSvpBLz6NJ+irX2iXeAODshnqP3nK8
	 y3HkIQoUEiz2+jfkByasoFZhfF85Ijk+mF//+MRoqw3xw6j06xCC2Dn690AMgJ23OXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bDXgJqtWKVe9w7PQsrm0I1EZ65y6cQA+FV52cNTrqbw=;
	b=M9HgcuZE7FKdpViWf7QHCyyEDE/BCp1pRE4i5bZ4ANijf+RC+eNBhJL4b8ZQAzzlqROC
	 dqCtCqN8GtRwjMz7XAw4PIJVpU1S6ygbMMmdxG4bHkTQdcse8L8oozFpAYvf2iapUtcVB
	 CpJ17L4D8XsganrzjHJPpeRJyaUI+BEkVWKSP5XdkXbNvy1enJAAhj7fEVLjehWcb1XI2
	 VKbyNaG/1MdV0hkBa0CuvEqL2ODxJldU511xud++GrCmg6Cp2lkO5RDLVgEFO1yJrm72m
	 AQJ8qKJ+cewEGmd7SEMXpYc0mgZOouwIKv7tpMD1V/fC033KE0DhM9b116EHPb8cfjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw3AE7yE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdvwPMJQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F1F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw3AE7yE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdvwPMJQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GCbv3726684
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bDXgJqtWKVe9w7PQsrm0I1
	EZ65y6cQA+FV52cNTrqbw=; b=nw3AE7yEYpOjJoBZfmY4kNVd2Dtujgdt9xSb5Z
	Hk730Yk54zf3kC80bSmnp7i8D//66ZmqJP3+o3i1DAXqKl/pZL9Fzx/iBqZEk+gU
	WOYjDL2abWNdKTeS+Uaz1lBBQt1HbAPiJ4tkapG2NXJUmyIs+M52/TyukMF1g0eL
	JOpaSE9gnGMGR+2dckyKRzZ74W0ekwl9PEpUxTVPhyzYG44o4lbVi6Z5aXg9e6HZ
	MWSeOJPJuUX+zYh4yQ/nk7WHXvJjHmImW3mbOkrPG1SaMz5LnU6WhYNqUDbnIf3y
	0xHsSUT4/x1HkusFA1Rvz5+xBnNs3mkAg5uauNi9iR7VTr9w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98c590-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so442481eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797312360; x=1797917160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDXgJqtWKVe9w7PQsrm0I1EZ65y6cQA+FV52cNTrqbw=;
        b=kdvwPMJQGjsN1cTURh1aF+pl5jzVOFgxVH3P6MiieDh4P6+tAXqZFAkC5Hynm+jil0
         wAEK9i8k1k4AeBe6JvDBWh68PDGE//BJiyilPUPcIE/tDY/2jskR/tsHYG1ocsIN7SYO
         Z+u24xD0y+RpC6fo9g3HhncqWXma9B8zZ4td0bLZk64wS02u6if3Wu6I3o6z2ga5EXgQ
         TnAcZDdV48YkwG4KDJtuxcKDp8aGF2tNOlVXFadX+Ix2OoOeeUtxjdPD0U3Hj/Iyd6o2
         1yHKxiX7ZGq9nuSxz4XaofFITusK6OnlAeeVVPUUZCM/IhqqloWSv9elOzhqpHTgaXb/
         SAaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312360; x=1797917160;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bDXgJqtWKVe9w7PQsrm0I1EZ65y6cQA+FV52cNTrqbw=;
        b=PaYo2ZfcL48/l626kvGRakRFKkJOV7wD++bYhBPc1WO1b0ZUZDSmiL7YTFDZSNuR2C
         /oaoaxpX+phEi/cOi24wFjTn04iFspqjh/RnL47/83va6kOsKnTPMpciZubWl8+G/cX0
         V5MUg+UeA6NwlXhvpp1zaVlpyHzCRs6JTkhgKkEu56UrrnCZ487TS9nRVI+uh0D8lqp9
         5oB76BXbyr5D31GwK+XJeDY+Dx5HpOjNCNpOgzEUu1Eqc9C+ApNsfSMwom5Cs45qnYOc
         RPnztjQ/vF+2IWv5KyoAYa9lLfLaLN3C/DU+5qHJovYwI2fC8yMOU008M26zGxFr1NP3
         Xt+Q==
X-Gm-Message-State: AB4q+uHK7im4UAJ+gFvv1K3N60lbA68N4DGRonc6cP9jUxe35cNzx3Cu
	reQOcLh0m63ozxFl1oQ0X5W5qKGZ9q+Zkf9DP6tD1tPnQKh0pfRLIp94a5Az30YIWZXnKWJq2t9
	EkQX0mYD3nkrU2vnw0xywmql1T9fgWBMMyHeVD9uvcpqW3uZrndjpH7hxx9FdDWrNrYuII9gFZZ
	k=
X-Gm-Gg: AZFdTZdc0q3fgq0mPIIZ9l1n55ZLVdy39sm9UeUETI5wjM0GC0aFUTknt5BnLJb78qv
	N6n3JUfHt93fmvTlrUCn9N1QVDPJKmQIdhCYKz1kFle4h7Rc6456Tm4oPYhSw6jMYsrbd2+jC05
	CDOYwmxs/A29nGQNxsvoZvnlZ4TSVAOazE9sPu6m66bCFpsr9TyLu/ZNvyo08JfeIfYz0SwCL2K
	GODBXJ14HEodUzS9duP/xUJ1Z6+vhXbvPgXNGuESMjQaRwZsTP/Eqg0rAZ46Xf/1gXZY87g5EII
	IFgyrABKWFN2APlJI2qCMjRb6uyHTP5xYUspW1laWct6nZB7MeQW56lmfRvv5Xe+M8Zot4ba/ko
	xOV5WxmI1V/DsllSvIFD1g+yB+o7S0J2fujD2CqB8BXm/9+OAyYYSxp22sfQVxzg=
X-Received: by 2002:a05:7300:2d04:b0:384:2662:a7fe with SMTP id 5a478bee46e88-389fc80880fmr10658766eec.1.1797312359189;
        Mon, 14 Dec 2026 21:25:59 -0800 (PST)
X-Received: by 2002:a05:7300:2d04:b0:384:2662:a7fe with SMTP id 5a478bee46e88-389fc80880fmr10658720eec.1.1797312358401;
        Mon, 14 Dec 2026 21:25:58 -0800 (PST)
Received: from quoll ([159.192.26.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm1953127eec.25.2026.12.14.21.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:25:57 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH v3 1/2] iio: MAINTAINERS: Drop redundant iio list from drivers
Date: Tue, 15 Dec 2026 06:25:24 +0100
Message-ID: <20261215052524.53786-3-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=46434; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=OQw9krXf7U1IjcF7HyT5gXY7FRnHC3nM0M+YptFa6ac=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrIM9EOx+SWjlRjUjsEvUztCEv3mrKdk5MCdYFB
 luuclkWMUqJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayDPRAAKCRDBN2bmhouD
 1zmjD/9LJ0JRGHA+CExlKpRDIV1dtWL+VV/2rHd7WkdACA6zfMQX/jVkiWL9uwqlwSV0EAx0q16
 moy/WEzEhNMR/UzdtFAQjCJEX30BsTiXr7zSWPoAlbzuESQaOvd0iA0+B/sm3kHAqFuQt1nzRNX
 aTT+RSHOOAJ1lo+rEZIbFTz5FCd04GGiELt1YdoxqaryRjiIY5fEJ9hAEwwqkB3ULQqlyn3foC1
 bSxwDT576nvpkehbbhsOv7YjTP3KtmbZmp+9uEe9FrUuGbcBznZdE72+l1kHUk4xYou2/agrgv4
 gMfXG0Uq3Mcij6K/BmJLQ9A2EEfjT5wJ8QDqY0CQSwvscY22xvX3E7DS8QvH2sHqy78ei39Xqzb
 79JhK8cWMIZ0kcnMTj+n//QrpkCbpB8Fij7jD4J7wRWVusufyl5YbVV6y4PgF8iQVt5Wjww7stE
 mPngyTHY+ztw5erFaOUH8ENCZ6dg96T5Xn+DXQ/GJwTplTeqnaJXGMVQ7cwPij94YVU/Boncexp
 xFDyn90N/cSC6qhXWjmXqdomD6tDPUv/VZN9Yv0DAz2kAc8YKILxuMUnU1u1pkkVqskhm+xtx2E
 W2wLwMxL1if3L31Wbq9k2VATGdqsIvv17VN3UixMTE2o+5ik9gG0sbCLKq2ub+NaDifgxB99ULc 42gwMh5l4uxn3cA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20cf68 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7eV0WBx7AjGjFx9pUeSXNQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gAnH3GRIAAAA:8 a=H0sDtNJ9AAAA:8 a=8b9GpE9nAAAA:8 a=VwQbUJbxAAAA:8
 a=bUQKSiCPAAAA:8 a=In8RU02eAAAA:8 a=NEAV23lmAAAA:8 a=UIDv1FBeAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=IpJZQVW2AAAA:8
 a=gMGSIIXKAAAA:8 a=440cDlBIAAAA:8 a=KswcrvPXAAAA:8 a=P-IC7800AAAA:8
 a=1XWaLZrsAAAA:8 a=VnNF1IyMAAAA:8 a=XYAwZIGsAAAA:8 a=sfOm8-O8AAAA:8
 a=3-RhneuVAAAA:8 a=8AirrxEcAAAA:8 a=GYSh3LzNAAAA:8 a=b3CbU_ItAAAA:8
 a=yC-0_ovQAAAA:8 a=ANv9NCA0AAAA:8 a=lo7hCSqnAAAA:8 a=zd2uoN0lAAAA:8
 a=Gk1ku15RpnOSjMsPmZsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=3Uj0md124aP3qaPxLWdR:22 a=T3LWEMljR5ZiDmsYVIUa:22
 a=-fHZXUhsFbuwFN3fwQAr:22 a=OQMbmYj8IeeNKosVW5Ni:22 a=IawgGOuG5U0WyFbmm1f5:22
 a=ALZy4FCaHkhl-KKBbpRU:22 a=d9D1X1bx8dWolqnE4HNT:22 a=Rpf4wqBcZicXa_Um1a_M:22
 a=d3PnA9EDa4IxuAV0gXij:22 a=E8ToXWR_bxluHZ7gmE-Z:22 a=TvTJqdcANYtsRzA46cdi:22
 a=VLVLkjT_5ZicWzSuYqSo:22
X-Proofpoint-GUID: V9BJZ-qfMa2572CzKk-ZLXFFOna4uXML
X-Proofpoint-ORIG-GUID: V9BJZ-qfMa2572CzKk-ZLXFFOna4uXML
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfX1BNNY6Wbq2B+
 w++qGXb8I8HPYnlyiYEHCy8uajikRg4txxaiQPkf23jhafvBAinlFCR7PoeSwjC07IsgkwXywbU
 pmyPrcbAy1jRy9LvaHfjPwm5EJti8+rX7CPVzXhkFoM+tG7lFjb8wWbpyXOIx6+0fUEpgiJGLJ6
 cWgMw6AHEzh4jlWR9P1vFgFNSMHIl6iNBiTF2sd0N2Ws03pfpZLidLZnX4DZsLRFDu6EvLJ4RHA
 IkEe4tSwFydxNwUxaSILP5/ulkUjs+89ZQyHyaNE+IF7yZ1julOonV10TzsPsUvEwR8TOV68UtT
 W5NtbqwFaHvaVM85Feq6Dfxux6bmTQbVIPPPUzE8uOcFqM76B8sD9imxODp69rUB2omM3VIAGew
 YbPiOdM1oCBYD9/F7Na82nHPV5rYW7Ljq2Fc4Dbp8xn7xCIkFXFJf2q5KT7hBEKGT4HVEpW9NJ7
 VxhWAjniDxuTwPkZfeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfXzAFEKDQtclga
 pmclFlecVb/gzWeajQ5qIpQuZpOkRGqq24izJ+5R7qBzk/rRzxkzk4c4DrEvVcvie9/30y7VVbs
 3TjBPByst/kuSTJeO5m5sv5FeM5vk0o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150021

Individual driver maintainer entries (not subsystem) do not need to
repeat the generic subsystem mailing lists in "L:", because
get_maintainers.pl will get them from the subsystem entry. They only
need to mention additional lists, e.g. SoC-specific ones, or list the
IIO if it includes any file pattern not matched by IIO subsystem entry,
like driver-specific Documentation/ABI/ files.

Having the list address listed for each driver entry is noticeable
duplication of data without any benefits.  Better if entries contain
only the useful part of information.  If list address is ever changed,
then less places would need to be updated.

Change has no impact on get_maintainers.pl output when used by tools
like b4, but when used manually the output differs a bit:

$ scripts/get_maintainer.pl -f drivers/iio/potentiometer/ad5110.c
Before:
  linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
  linux-iio@vger.kernel.org (open list:AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DR...)

After:
  linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
  linux-iio@vger.kernel.org (open list:IIO SUBSYSTEM AND DRIVERS)

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Acked-by: William Breathitt Gray <wbg@kernel.org> # STX104 and CIO-DAC
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v3:
1. Ack

Changes in v2:
1. Add Documentation/ABI/testing/debugfs-iio
2. Drop few more entries after rebase
3. Rb tag
---
 MAINTAINERS | 155 +---------------------------------------------------
 1 file changed, 1 insertion(+), 154 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 428f0b9b4972..5891bd4004fd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -464,7 +464,6 @@ F:	sound/pci/ad1889.*
 
 AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DRIVER
 M:	Mugilraj Dhavachelvan <dmugil2000@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/potentiometer/ad5110.c
 
@@ -485,7 +484,6 @@ F:	drivers/regulator/ad5398.c
 AD5446	ANALOG DEVICES INC AD5446 DAC DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5446.yaml
@@ -674,7 +672,6 @@ F:	drivers/input/misc/adxl34x.c
 
 ADXL355 THREE-AXIS DIGITAL ACCELEROMETER DRIVER
 M:	Puranjay Mohan <puranjay@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/accel/adi,adxl355.yaml
 F:	drivers/iio/accel/adxl355.h
@@ -685,7 +682,6 @@ F:	drivers/iio/accel/adxl355_spi.c
 ADXL367 THREE-AXIS DIGITAL ACCELEROMETER DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/accel/adi,adxl367.yaml
@@ -1532,14 +1528,12 @@ F:	drivers/media/platform/amphion/
 
 AMS AS73211 DRIVER
 M:	Christian Eggers <ceggers@arri.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,as73211.yaml
 F:	drivers/iio/light/as73211.c
 
 AMS AS7343 DRIVER
 M:	Chang Yu <marcus.yu.56@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/ams,as7343.yaml
 F:	drivers/iio/light/as7343.c
@@ -1570,7 +1564,6 @@ F:	drivers/net/amt.c
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad3530r.yaml
@@ -1579,7 +1572,6 @@ F:	drivers/iio/dac/ad3530r.c
 
 ANALOG DEVICES INC AD3552R DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad3552r.yaml
@@ -1588,7 +1580,6 @@ F:	drivers/iio/dac/ad3552r.c
 
 ANALOG DEVICES INC AD4000 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
@@ -1599,7 +1590,6 @@ AD4030 ADC DRIVER (AD4030-24/AD4630-16/AD4630-24/AD4632-16/AD4632-24)
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	Esteban Blanc <eblanc@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4030.yaml
@@ -1616,7 +1606,6 @@ F:	drivers/iio/adc/ad4062.c
 
 ANALOG DEVICES INC AD4080 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4080.yaml
@@ -1625,7 +1614,6 @@ F:	drivers/iio/adc/ad4080.c
 ANALOG DEVICES INC AD4130 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-ad4130
@@ -1634,7 +1622,6 @@ F:	drivers/iio/adc/ad4130.c
 
 ANALOG DEVICES INC AD4134 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4134.yaml
@@ -1643,7 +1630,6 @@ F:	drivers/iio/adc/ad4134.c
 
 ANALOG DEVICES INC AD4170-4 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -1651,7 +1637,6 @@ F:	drivers/iio/adc/ad4170-4.c
 
 ANALOG DEVICES INC AD4691 DRIVER
 M:	Radu Sabau <radu.sabau@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4691.yaml
@@ -1662,7 +1647,6 @@ ANALOG DEVICES INC AD4695 DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Nuno Sá <nuno.sa@analog.com>
 R:	David Lechner <dlechner@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4695.yaml
@@ -1674,7 +1658,6 @@ ANALOG DEVICES INC AD4851 DRIVER
 M:	Sergiu Cuciurean <sergiu.cuciurean@analog.com>
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
 R:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad4851.yaml
@@ -1682,7 +1665,6 @@ F:	drivers/iio/adc/ad4851.c
 
 ANALOG DEVICES INC AD5529R DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5529r.yaml
@@ -1690,7 +1672,6 @@ F:	drivers/iio/dac/ad5529r.c
 
 ANALOG DEVICES INC AD5706R DRIVER
 M:	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad5706r.yaml
@@ -1698,7 +1679,6 @@ F:	drivers/iio/dac/ad5706r.c
 
 ANALOG DEVICES INC AD7091R DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://ez.analog.com/community/linux-device-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7091r*
@@ -1706,7 +1686,6 @@ F:	drivers/iio/adc/ad7091r*
 
 ANALOG DEVICES INC AD7191 DRIVER
 M:	Alisa-Dariana Roman <alisa.roman@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7191.yaml
@@ -1715,7 +1694,6 @@ F:	drivers/iio/adc/ad7191.c
 
 ANALOG DEVICES INC AD7192 DRIVER
 M:	Alisa-Dariana Roman <alisa.roman@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7192.yaml
@@ -1723,7 +1701,6 @@ F:	drivers/iio/adc/ad7192.c
 
 ANALOG DEVICES INC AD7292 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7292.yaml
@@ -1731,7 +1708,6 @@ F:	drivers/iio/adc/ad7292.c
 
 ANALOG DEVICES INC AD7293 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad7293.yaml
@@ -1740,7 +1716,6 @@ F:	drivers/iio/dac/ad7293.c
 ANALOG DEVICES INC AD74115 DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/addac/adi,ad74115.yaml
@@ -1749,7 +1724,6 @@ F:	drivers/iio/addac/ad74115.c
 ANALOG DEVICES INC AD74413R DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/addac/adi,ad74413r.yaml
@@ -1769,7 +1743,6 @@ F:	drivers/iio/adc/ad7625.c
 
 ANALOG DEVICES INC AD7768-1 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7768-1.yaml
@@ -1778,7 +1751,6 @@ F:	include/dt-bindings/iio/adc/adi,ad7768-1.h
 
 ANALOG DEVICES INC AD7768 DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7768.yaml
@@ -1788,7 +1760,6 @@ F:	drivers/iio/adc/ad7768.c
 ANALOG DEVICES INC AD7780 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Renato Lui Geh <renatogeh@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7780.yaml
@@ -1797,7 +1768,6 @@ F:	drivers/iio/adc/ad7780.c
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ad8366.yaml
@@ -1806,7 +1776,6 @@ F:	drivers/iio/amplifiers/ad8366.c
 ANALOG DEVICES INC AD9467 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/debugfs-iio-ad9467
@@ -1815,7 +1784,6 @@ F:	drivers/iio/adc/ad9467.c
 
 ANALOG DEVICES INC AD8460 DRIVER
 M:	Mariel Tinaco <Mariel.Tinaco@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad8460.yaml
@@ -1824,7 +1792,6 @@ F:	drivers/iio/dac/ad8460.c
 ANALOG DEVICES INC AD9739a DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad9739a.yaml
@@ -1832,7 +1799,6 @@ F:	drivers/iio/dac/ad9739a.c
 
 ANALOG DEVICES INC AD9910 DRIVER
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/debugfs-iio-ad9910
@@ -1846,7 +1812,6 @@ F:	drivers/iio/frequency/ad9910.h
 
 ANALOG DEVICES INC MAX22007 DRIVER
 M:	Janani Sunil <janani.sunil@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,max22007.yaml
@@ -1854,7 +1819,6 @@ F:	drivers/iio/dac/max22007.c
 
 ANALOG DEVICES INC MAX30210 DRIVER
 M:	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/temperature/adi,max30210.yaml
@@ -1862,7 +1826,6 @@ F:	drivers/iio/temperature/max30210.c
 
 ANALOG DEVICES INC ADA4250 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,ada4250.yaml
@@ -1870,7 +1833,6 @@ F:	drivers/iio/amplifiers/ada4250.c
 
 ANALOG DEVICES INC ADE9000 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ade9000.yaml
@@ -1878,7 +1840,6 @@ F:	drivers/iio/adc/ade9000.c
 
 ANALOG DEVICES INC ADF41513 DRIVER
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adf41513.yaml
@@ -1887,7 +1848,6 @@ F:	drivers/iio/frequency/adf41513.c
 
 ANALOG DEVICES INC ADF4377 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adf4377.yaml
@@ -1909,7 +1869,6 @@ F:	drivers/net/phy/adin.c
 
 ANALOG DEVICES INC ADIS DRIVER LIBRARY
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/imu/adis.c
 F:	drivers/iio/imu/adis_buffer.c
@@ -1918,7 +1877,6 @@ F:	include/linux/iio/imu/adis.h
 
 ANALOG DEVICES INC ADIS16460 DRIVER
 M:	Dragos Bogdan <dragos.bogdan@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16460.yaml
@@ -1926,7 +1884,6 @@ F:	drivers/iio/imu/adis16460.c
 
 ANALOG DEVICES INC ADIS16475 DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16475.yaml
@@ -1937,14 +1894,12 @@ M:	Nuno Sa <nuno.sa@analog.com>
 M:	Ramona Gradinariu <ramona.gradinariu@analog.com>
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
 M:	Robert Budai <robert.budai@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16550.yaml
 
 ANALOG DEVICES INC ADIS16607 DRIVER
 M:	Radu Sabau <radu.sabau@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/imu/adi,adis16607.yaml
@@ -1952,7 +1907,6 @@ F:	drivers/iio/imu/adis16607.c
 
 ANALOG DEVICES INC ADL8113 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/amplifiers/adi,adl8113.yaml
@@ -1968,7 +1922,6 @@ F:	drivers/hwmon/adm1177.c
 
 ANALOG DEVICES INC ADMFM2000 DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admfm2000.yaml
@@ -1976,7 +1929,6 @@ F:	drivers/iio/frequency/admfm2000.c
 
 ANALOG DEVICES INC ADMV1013 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1013.yaml
@@ -1984,7 +1936,6 @@ F:	drivers/iio/frequency/admv1013.c
 
 ANALOG DEVICES INC ADMV1014 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1014.yaml
@@ -1992,7 +1943,6 @@ F:	drivers/iio/frequency/admv1014.c
 
 ANALOG DEVICES INC ADMV8818 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/filter/adi,admv8818.yaml
@@ -2014,7 +1964,6 @@ F:	drivers/power/supply/adp5061.c
 
 ANALOG DEVICES INC ADRF6780 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,adrf6780.yaml
@@ -2056,7 +2005,6 @@ F:	drivers/media/i2c/adv7842*
 
 ANALOG DEVICES INC ADXRS290 DRIVER
 M:	Nishant Malpani <nish.malpani25@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/gyroscope/adi,adxrs290.yaml
 F:	drivers/iio/gyro/adxrs290.c
@@ -2079,7 +2027,6 @@ F:	sound/soc/codecs/ssm*
 
 ANALOG DEVICES INC AXI DAC DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,axi-dac.yaml
@@ -2187,7 +2134,6 @@ F:	sound/aoa/
 
 APEX EMBEDDED SYSTEMS STX104 IIO DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/addac/stx104.c
 
@@ -4161,21 +4107,18 @@ F:	drivers/media/i2c/ak7375.c
 
 ASAHI KASEI AK8974 DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/chemical/aosong,ags02ma.yaml
 F:	drivers/iio/chemical/ags02ma.c
 
 AOSONG ADP810 DIFFERENTIAL PRESSURE SENSOR DRIVER
 M:	Akhilesh Patil <akhilesh.patil@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/aosong,adp810.yaml
 F:	drivers/iio/pressure/adp810.c
@@ -4604,14 +4547,12 @@ F:	include/uapi/linux/map_to_7segment.h
 
 AVAGO APDS9306 AMBIENT LIGHT SENSOR DRIVER
 M:	Subhajit Ghosh <subhajit.ghosh@tweaklogic.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/avago,apds9300.yaml
 F:	drivers/iio/light/apds9306.c
 
 AVIA HX711 ANALOG DIGITAL CONVERTER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/avia-hx711.yaml
 F:	drivers/iio/adc/hx711.c
@@ -4652,7 +4593,6 @@ AXIADO SARADC DRIVER
 M:	Petar Stepanovic <pstepanovic@axiado.com>
 M:	Akhila Kavi <akavi@axiado.com>
 M:	Prasad Bolisetty <pbolisetty@axiado.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/axiado,ax3000-saradc.yaml
 F:	drivers/iio/adc/axiado_saradc.c
@@ -4867,7 +4807,6 @@ F:	fs/befs/
 
 BENEWAKE TF-LUNA LIDAR IIO DRIVER
 M:	Vidhu Sarwal <vidhu.linux@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/benewake,tf-luna.yaml
 F:	drivers/iio/proximity/tf-luna.c
@@ -5041,28 +4980,24 @@ F:	tools/testing/selftests/drivers/net/bonding/
 
 BOSCH SENSORTEC BMA220 ACCELEROMETER IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma220.yaml
 F:	drivers/iio/accel/bma220*
 
 BOSCH SENSORTEC BMA400 ACCELEROMETER IIO DRIVER
 M:	Dan Robertson <dan@dlrobertson.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/accel/bosch,bma400.yaml
 F:	drivers/iio/accel/bma400*
 
 BOSCH SENSORTEC BMI270 IMU IIO DRIVER
 M:	Alex Lanzano <lanzano.alex@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi270.yaml
 F:	drivers/iio/imu/bmi270/
 
 BOSCH SENSORTEC BMI323 IMU IIO DRIVER
 M:	Jagath Jog J <jagathjog1996@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
 F:	drivers/iio/imu/bmi323/
@@ -5361,14 +5296,12 @@ F:	lib/buildid.c
 
 BROADCOM APDS9160 AMBIENT LIGHT SENSOR AND PROXIMITY DRIVER
 M:	Mikael Gonella-Bolduc <m.gonella.bolduc@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/brcm,apds9160.yaml
 F:	drivers/iio/light/apds9160.c
 
 BROADCOM APDS9999 AMBIENT LIGHT SENSOR DRIVER
 M:	Jose A. Perez de Azpillaga <azpijr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/brcm,apds9999.yaml
 F:	drivers/iio/light/apds9999.c
@@ -7712,7 +7645,6 @@ F:	drivers/misc/dw-xdata-pcie.c
 
 DEVANTECH SRF ULTRASONIC RANGER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-distance-srf08
 F:	drivers/iio/proximity/srf*.c
@@ -7843,7 +7775,6 @@ F:	drivers/rtc/rtc-sd2405al.c
 
 DFROBOT SEN0322 DRIVER
 M:	Tóth János <gomba007@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/chemical/sen0322.c
 
@@ -11298,7 +11229,6 @@ F:	scripts/gdb/
 
 GE HEALTHCARE PMC ADC DRIVER
 M:	Herve Codina <herve.codina@bootlin.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/gehc,pmc-adc.yaml
 F:	drivers/iio/adc/gehc-pmc-adc.c
@@ -12350,14 +12280,12 @@ F:	tools/testing/selftests/mm/*hmm*
 
 HONEYWELL ABP2030PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,abp2030pa.yaml
 F:	drivers/iio/pressure/abp2030pa*
 
 HONEYWELL HSC030PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,hsc030pa.yaml
 F:	drivers/iio/pressure/hsc030pa*
@@ -12365,7 +12293,6 @@ F:	drivers/iio/pressure/hsc030pa*
 HONEYWELL MPRLS0025PA PRESSURE SENSOR SERIES IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
 M:	Petre Rodan <petre.rodan@subdimension.ro>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/honeywell,mprls0025pa.yaml
 F:	drivers/iio/pressure/mprls0025pa*
@@ -12466,7 +12393,6 @@ F:	include/linux/hte.h
 
 HTS221 TEMPERATURE-HUMIDITY IIO DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	http://www.st.com/
 F:	Documentation/devicetree/bindings/iio/humidity/st,hts221.yaml
@@ -13079,7 +13005,6 @@ F:	drivers/media/rc/iguanair.c
 
 IIO ADC HELPERS
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/industrialio-adc.c
 F:	include/linux/iio/adc-helpers.h
@@ -13087,7 +13012,6 @@ F:	include/linux/iio/adc-helpers.h
 IIO BACKEND FRAMEWORK
 M:	Nuno Sa <nuno.sa@analog.com>
 R:	Olivier Moysan <olivier.moysan@foss.st.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/debugfs-iio-backend
 F:	drivers/iio/industrialio-backend.c
@@ -13095,7 +13019,6 @@ F:	include/linux/iio/backend.h
 
 IIO DIGITAL POTENTIOMETER DAC
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-dac-dpot-dac
 F:	Documentation/devicetree/bindings/iio/dac/dpot-dac.yaml
@@ -13103,7 +13026,6 @@ F:	drivers/iio/dac/dpot-dac.c
 
 IIO ENVELOPE DETECTOR
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-envelope-detector
 F:	Documentation/devicetree/bindings/iio/adc/envelope-detector.yaml
@@ -13111,7 +13033,6 @@ F:	drivers/iio/adc/envelope-detector.c
 
 IIO LIGHT SENSOR GAIN-TIME-SCALE HELPERS
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/industrialio-gts-helper.c
 F:	include/linux/iio/iio-gts-helper.h
@@ -13119,14 +13040,12 @@ F:	drivers/iio/test/iio-test-gts.c
 
 IIO MULTIPLEXER
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
 F:	drivers/iio/multiplexer/iio-mux.c
 
 IIO SCMI BASED DRIVER
 M:	Jyoti Bhayana <jbhayana@google.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/common/scmi_sensors/scmi_iio.c
 
@@ -13140,6 +13059,7 @@ S:	Maintained
 Q:	https://patchwork.kernel.org/project/linux-iio/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
 F:	Documentation/ABI/testing/configfs-iio*
+F:	Documentation/ABI/testing/debugfs-iio*
 F:	Documentation/ABI/testing/sysfs-bus-iio*
 F:	Documentation/devicetree/bindings/iio/
 F:	Documentation/driver-api/iio/
@@ -13152,7 +13072,6 @@ F:	tools/iio/
 
 IIO CORE KUNIT TESTS
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/test/iio-test-channel-prefix.c
 F:	drivers/iio/test/iio-test-channel-write.c
@@ -13160,7 +13079,6 @@ F:	drivers/iio/test/iio-test-format.c
 
 IIO UNIT CONVERTER
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/afe/current-sense-amplifier.yaml
 F:	Documentation/devicetree/bindings/iio/afe/current-sense-shunt.yaml
@@ -13253,7 +13171,6 @@ F:	include/linux/ipack.h
 
 INFINEON DPS310 Driver
 M:	Eddie James <eajames@linux.ibm.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/pressure/infineon,dps310.yaml
 F:	drivers/iio/pressure/dps310.c
@@ -13267,7 +13184,6 @@ F:	sound/soc/codecs/peb2466.c
 
 INFINEON TLV493D Driver
 M:	Dixit Parmar <dixitparmar19@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://www.infineon.com/part/TLV493D-A1B6
 F:	Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -14131,7 +14047,6 @@ F:	drivers/media/i2c/isl7998x.c
 
 INVENSENSE ICM-426xx IMU DRIVER
 M:	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/ABI/testing/sysfs-bus-iio-inv_icm42600
@@ -14140,7 +14055,6 @@ F:	drivers/iio/imu/inv_icm42600/
 
 INVENSENSE ICM-456xx IMU DRIVER
 M:	Remi Buisson <remi.buisson@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,icm45600.yaml
@@ -14148,14 +14062,12 @@ F:	drivers/iio/imu/inv_icm45600/
 
 INVENSENSE MPU-3050 GYROSCOPE DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/gyroscope/invensense,mpu3050.yaml
 F:	drivers/iio/gyro/mpu3050*
 
 INVENSENSE MPU-6050 IMU DRIVER
 M:	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://invensense.tdk.com/
 F:	Documentation/devicetree/bindings/iio/imu/invensense,mpu6050.yaml
@@ -15126,7 +15038,6 @@ F:	include/linux/mfd/khadas-mcu.h
 
 KIONIX/ROHM KX022A ACCELEROMETER
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/accel/kionix-kx022a*
 
@@ -16038,14 +15949,12 @@ F:	drivers/power/supply/lt8491_charger.c
 
 LTC1660 DAC DRIVER
 M:	Marcus Folkesson <marcus.folkesson@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/dac/lltc,ltc1660.yaml
 F:	drivers/iio/dac/ltc1660.c
 
 LTC2378 IIO ADC DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ltc2378.yaml
@@ -16054,7 +15963,6 @@ F:	drivers/iio/adc/ltc2378.c
 LTC2664 IIO DAC DRIVER
 M:	Michael Hennerich <michael.hennerich@analog.com>
 M:	Kim Seer Paller <kimseer.paller@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ltc2664.yaml
@@ -16063,7 +15971,6 @@ F:	drivers/iio/dac/ltc2664.c
 
 LTC2688 IIO DAC DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/ABI/testing/sysfs-bus-iio-dac-ltc2688
@@ -16091,7 +15998,6 @@ F:	drivers/hwmon/ltc2991.c
 
 LTC2983 IIO TEMPERATURE DRIVER
 M:	Nuno Sá <nuno.sa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/temperature/adi,ltc2983.yaml
@@ -16163,7 +16069,6 @@ T:	git https://github.com/linux-test-project/ltp.git
 
 LTR390 AMBIENT/UV LIGHT SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/liteon,ltr390.yaml
 F:	drivers/iio/light/ltr390.c
@@ -16554,7 +16459,6 @@ F:	include/uapi/linux/matroxfb.h
 MAX14001/MAX14002 IIO ADC DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
 M:	Marilene Andrade Garcia <marilene.agarcia@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,max14001.yaml
@@ -16669,7 +16573,6 @@ F:	sound/soc/codecs/max9860.*
 
 MAXBOTIX ULTRASONIC RANGER IIO DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/maxbotix,mb1232.yaml
 F:	drivers/iio/proximity/mb1232.c
@@ -16683,7 +16586,6 @@ F:	drivers/media/i2c/maxim-serdes/
 
 MAXIM MAX11205 DRIVER
 M:	Ramona Bolboaca <ramona.bolboaca@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/maxim,max11205.yaml
@@ -16719,14 +16621,12 @@ F:	drivers/regulator/max20086-regulator.c
 
 MAXIM MAX30208 TEMPERATURE SENSOR DRIVER
 M:	Marcelo Schmitt <marcelo.schmitt@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/temperature/max30208.c
 
 MAXIM MAX40080 CURRENT SENSE AMPLIFIER DRIVER
 M:	Ciprian Hegbeli <ciprian.hegbeli@analog.com>
 M:	Stefan Popa <stefan.popa@analog.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,max40080.yaml
@@ -16892,7 +16792,6 @@ F:	drivers/net/can/spi/mcp251xfd/
 
 MCP4018 AND MCP4531 MICROCHIP DIGITAL POTENTIOMETER DRIVERS
 M:	Peter Rosin <peda@lysator.liu.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/potentiometer/adi,ad5246-005.yaml
 F:	drivers/iio/potentiometer/mcp4018.c
@@ -16900,14 +16799,12 @@ F:	drivers/iio/potentiometer/mcp4531.c
 
 MCP47FEB02 MICROCHIP DAC DRIVER
 M:	Ariana Lazar <ariana.lazar@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp47feb02.yaml
 F:	drivers/iio/dac/mcp47feb02*
 
 MCP4821 DAC DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp4821.yaml
 F:	drivers/iio/dac/mcp4821.c
@@ -16930,7 +16827,6 @@ F:	include/linux/mdio/mdio-regmap.h
 
 MEASUREMENT COMPUTING CIO-DAC IIO DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/dac/cio-dac.c
 
@@ -17331,7 +17227,6 @@ F:	drivers/mmc/host/mtk-sd.c
 
 MEDIATEK MT6323 PMIC AUXADC DRIVER
 M:	Roman Vivchar <rva333@protonmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/mt6323-auxadc.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6323-auxadc.h
@@ -17343,7 +17238,6 @@ F:	drivers/nvmem/mt6323-efuse.c
 
 MEDIATEK MT6397 PMIC AUXADC DRIVER
 M:	Ryan Brue <ryanbrue.dev@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/adc/mt6397-auxadc.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6397-auxadc.h
@@ -17501,21 +17395,18 @@ F:	drivers/scsi/megaraid/
 
 MELEXIS MLX90614 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90614.c
 
 MELEXIS MLX90632 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90632.c
 
 MELEXIS MLX90635 DRIVER
 M:	Crt Mori <cmo@melexis.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	http://www.melexis.com
 F:	drivers/iio/temperature/mlx90635.c
@@ -18277,7 +18168,6 @@ F:	include/uapi/mtd/
 
 MEMSIC MMC5983 MAGNETOMETER DRIVER
 M:	Vladislav Kulikov <vlad.kulikov.c@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5983.yaml
 F:	drivers/iio/magnetometer/mmc5983.c
@@ -18582,7 +18472,6 @@ F:	drivers/regulator/mcp16502.c
 
 MICROCHIP MCP3564 ADC DRIVER
 M:	Marius Cristea <marius.cristea@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/ABI/testing/sysfs-bus-iio-adc-mcp3564
 F:	Documentation/devicetree/bindings/iio/adc/microchip,mcp3564.yaml
@@ -18591,7 +18480,6 @@ F:	drivers/iio/adc/mcp3564.c
 MICROCHIP MCP3911 ADC DRIVER
 M:	Marcus Folkesson <marcus.folkesson@gmail.com>
 M:	Kent Gustavsson <kent@minoris.se>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/microchip,mcp3911.yaml
 F:	drivers/iio/adc/mcp3911.c
@@ -18631,14 +18519,12 @@ F:	include/dt-bindings/nvmem/microchip,sama7g5-otpc.h
 
 MICROCHIP PAC1921 POWER/CURRENT MONITOR DRIVER
 M:	Matteo Martelli <matteomartelli3@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/microchip,pac1921.yaml
 F:	drivers/iio/adc/pac1921.c
 
 MICROCHIP PAC1934 POWER/ENERGY MONITOR DRIVER
 M:	Marius Cristea <marius.cristea@microchip.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/microchip,pac1934.yaml
 F:	drivers/iio/adc/pac1934.c
@@ -18697,7 +18583,6 @@ F:	drivers/gpu/drm/bridge/microchip-lvds.c
 
 MICROCHIP SAMA5D2-COMPATIBLE ADC DRIVER
 M:	Eugen Hristev <ehristev@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
 F:	drivers/iio/adc/at91-sama5d2_adc.c
@@ -19460,7 +19345,6 @@ F:	drivers/hwmon/pmbus/d1u74t.c
 
 MURATA IRS-D200 PIR SENSOR DRIVER
 M:	Waqar Hameed <waqar.hameed@axis.com>
-L:	linux-iio@vger.kernel.org
 L:	kernel@axis.com
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/proximity/murata,irsd200.yaml
@@ -20153,7 +20037,6 @@ F:	net/sunrpc/
 
 NICERA D3-323-AA PIR SENSOR DRIVER
 M:	Waqar Hameed <waqar.hameed@axis.com>
-L:	linux-iio@vger.kernel.org
 L:	kernel@axis.com
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/proximity/nicera,d3323aa.yaml
@@ -20374,7 +20257,6 @@ F:	include/linux/mfd/nct6694.h
 
 NUVOTON NCT7201 IIO DRIVER
 M:	Eason Yang <j2anfernee@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/nuvoton,nct7201.yaml
 F:	drivers/iio/adc/nct7201.c
@@ -20500,7 +20382,6 @@ F:	drivers/spi/spi-nxp-fspi.c
 
 NXP FXAS21002C DRIVER
 M:	Rui Miguel Silva <rmfrfs@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/gyroscope/nxp,fxas21002c.yaml
 F:	drivers/iio/gyro/fxas21002c.h
@@ -20510,7 +20391,6 @@ F:	drivers/iio/gyro/fxas21002c_spi.c
 
 NXP i.MX 7D/6SX/6UL/93 AND VF610 ADC DRIVER
 M:	Haibo Chen <haibo.chen@nxp.com>
-L:	linux-iio@vger.kernel.org
 L:	imx@lists.linux.dev
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/fsl,imx7d-adc.yaml
@@ -20552,7 +20432,6 @@ NXP i.MX 8QXP ADC DRIVER
 M:	Cai Huoqing <cai.huoqing@linux.dev>
 M:	Haibo Chen <haibo.chen@nxp.com>
 L:	imx@lists.linux.dev
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/nxp,imx8qxp-adc.yaml
 F:	drivers/iio/adc/imx8qxp-adc.c
@@ -21572,7 +21451,6 @@ F:	drivers/platform/x86/panasonic-laptop.c
 
 PARALLAX PING IIO SENSOR DRIVER
 M:	Andreas Klinger <ak@it-klinger.de>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/parallax-ping.yaml
 F:	drivers/iio/proximity/ping.c
@@ -22614,7 +22492,6 @@ F:	drivers/scsi/pm8001/
 
 PNI RM3100 IIO DRIVER
 M:	Song Qiang <songqiang1304521@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/pni,rm3100.yaml
 F:	drivers/iio/magnetometer/rm3100*
@@ -23211,14 +23088,12 @@ F:	include/uapi/linux/fsl_mc.h
 
 QST QMC5883L 3-Axis Magnetic Sensor
 M:	Siratul Islam <siratul.islam@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc5883l.yaml
 F:	drivers/iio/magnetometer/qmc5883l.c
 
 QST QMC6308 3-AXIS MAGNETIC SENSOR
 M:	Jorijn van der Graaf <jorijnvdgraaf@catcrafts.net>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/qstcorp,qmc6308.yaml
 F:	drivers/iio/magnetometer/qmc6308.c
@@ -24186,7 +24061,6 @@ F:	drivers/ptp/ptp_rcar_gen4.c
 
 RENESAS R-CAR GYROADC DRIVER
 M:	Marek Vasut <marek.vasut+renesas@mailbox.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,rcar-gyroadc.yaml
 F:	drivers/iio/adc/rcar-gyroadc.c
@@ -24235,7 +24109,6 @@ F:	sound/soc/renesas/rz-ssi.c
 
 RENESAS RZ/G2L A/D DRIVER
 M:	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,rzg2l-adc.yaml
@@ -24260,7 +24133,6 @@ F:	drivers/media/platform/renesas/rzg2l-cru/
 
 RENESAS RZ/T2H / RZ/N2H A/D DRIVER
 M:	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-renesas-soc@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/renesas,r9a09g077-adc.yaml
@@ -24389,7 +24261,6 @@ F:	drivers/clk/clk-versaclock7.c
 
 RENESAS X9250 DIGITAL POTENTIOMETERS DRIVER
 M:	Herve Codina <herve.codina@bootlin.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/potentiometer/renesas,x9250.yaml
 F:	drivers/iio/potentiometer/x9250.c
@@ -24830,7 +24701,6 @@ F:	drivers/iio/adc/rohm-bd79124.c
 
 ROHM BH1745 COLOUR SENSOR
 M:	Mudit Sharma <muditsharma.info@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/light/bh1745.c
 
@@ -24842,13 +24712,11 @@ F:	drivers/iio/light/bh1750.c
 
 ROHM BM1390 PRESSURE SENSOR DRIVER
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/pressure/rohm-bm1390.c
 
 ROHM BU270xx LIGHT SENSOR DRIVERs
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/iio/light/rohm-bu27034.c
 
@@ -25934,7 +25802,6 @@ F:	drivers/iio/chemical/sgp40.c
 SENSIRION SLF3S LIQUID FLOW SENSOR DRIVER
 M:	Wadim Mueller <wafgo01@gmail.com>
 R:	Maxwell Doose <maxwell@maxwelld.cc>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/flow/sensirion,slf3s.yaml
 F:	drivers/iio/flow/slf3s.c
@@ -26018,7 +25885,6 @@ F:	net/smc/
 
 SHARP GP2AP002A00F/GP2AP002S00F SENSOR DRIVER
 M:	Linus Walleij <linusw@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
 F:	Documentation/devicetree/bindings/iio/light/sharp,gp2ap002.yaml
@@ -26970,7 +26836,6 @@ F:	arch/alpha/kernel/srm_env.c
 
 ST LSM6DSx IMU IIO DRIVER
 M:	Lorenzo Bianconi <lorenzo@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 W:	http://www.st.com/
 F:	Documentation/devicetree/bindings/iio/imu/st,lsm6dsx.yaml
@@ -27083,14 +26948,12 @@ F:	drivers/media/i2c/vgxy61.c
 
 ST VL53L0X ToF RANGER(I2C) IIO DRIVER
 M:	Song Qiang <songqiang1304521@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/st,vl53l0x.yaml
 F:	drivers/iio/proximity/vl53l0x-i2c.c
 
 ST VL53L1X ToF RANGER(I2C) IIO DRIVER
 M:	Siratul Islam <siratul.islam@linux.dev>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/proximity/st,vl53l0x.yaml
 F:	drivers/iio/proximity/vl53l1x-i2c.c
@@ -28223,7 +28086,6 @@ F:	drivers/usb/typec/tipd/
 
 TEXAS INSTRUMENTS' DAC7612 DAC DRIVER
 M:	Ricardo Ribalda <ribalda@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/dac/ti,dac7612.yaml
 F:	drivers/iio/dac/ti-dac7612.c
@@ -28278,7 +28140,6 @@ F:	drivers/iio/adc/ti-tla2528.c
 
 TEXAS INSTRUMENTS' TMP117 TEMPERATURE SENSOR DRIVER
 M:	Puranjay Mohan <puranjay@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml
 F:	drivers/iio/temperature/tmp117.c
@@ -28409,26 +28270,22 @@ TI ADC12xs and ROHM BD79104 ADC driver
 M:	Matti Vaittinen <mazziesaccount@gmail.com>
 S:	Maintained
 F:	drivers/iio/adc/ti-adc128s052.c
-L:	linux-iio@vger.kernel.org
 
 TI ADS1119 ADC DRIVER
 M:	Francesco Dolcini <francesco@dolcini.it>
 M:	João Paulo Gonçalves <jpaulo.silvagoncalves@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1119.yaml
 F:	drivers/iio/adc/ti-ads1119.c
 
 TI ADS112C04 ADC DRIVER
 M:	Kyle Hsieh <kylehsieh1995@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads112c04.yaml
 F:	drivers/iio/adc/ti-ads112c04.c
 
 TI ADS112C14 ADC DRIVER
 M:	David Lechner <dlechner@baylibre.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads112c14.yaml
 F:	Documentation/iio/ads112c14.rst
@@ -28436,21 +28293,18 @@ F:	drivers/iio/adc/ti-ads112c14.c
 
 TI ADS1018 ADC DRIVER
 M:	Kurt Borja <kuurtb@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
 F:	drivers/iio/adc/ti-ads1018.c
 
 TI ADS1262 ADC DRIVER
 M:	Kurt Borja <kuurtb@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads1262.yaml
 F:	drivers/iio/adc/ti-ads1262.c
 
 TI ADS7924 ADC DRIVER
 M:	Hugo Villeneuve <hugo@hugovil.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
 F:	drivers/iio/adc/ti-ads7924.c
@@ -28609,7 +28463,6 @@ F:	include/media/i2c/ds90*
 TI HDC302X HUMIDITY DRIVER
 M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
 M:	Li peiyu <579lpy@gmail.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/humidity/ti,hdc3020.yaml
 F:	drivers/iio/humidity/hdc3020.c
@@ -28671,7 +28524,6 @@ F:	drivers/regulator/lm51772-regulator.c
 TI LMP92064 ADC DRIVER
 M:	Leonard Göhrs <l.goehrs@pengutronix.de>
 R:	kernel@pengutronix.de
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,lmp92064.yaml
 F:	drivers/iio/adc/ti-lmp92064.c
@@ -28691,7 +28543,6 @@ F:	sound/soc/codecs/tas571x*
 
 TI TMAG5273 MAGNETOMETER DRIVER
 M:	Gerald Loacker <gerald.loacker@wolfvision.net>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/magnetometer/ti,tmag5273.yaml
 F:	drivers/iio/magnetometer/tmag5273.c
@@ -28706,7 +28557,6 @@ F:	drivers/nfc/trf7970a.c
 TI TSC2046 ADC DRIVER
 M:	Oleksij Rempel <o.rempel@pengutronix.de>
 R:	kernel@pengutronix.de
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/ti,tsc2046.yaml
 F:	drivers/iio/adc/ti-tsc2046.c
@@ -31219,7 +31069,6 @@ F:	drivers/platform/x86/xiaomi-wmi-keys.c
 XILINX AMS DRIVER
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 M:	Conall O'Griofa <conall.ogriofa@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,zynqmp-ams.yaml
 F:	drivers/iio/adc/xilinx-ams.c
@@ -31369,7 +31218,6 @@ F:	include/linux/cdx/edac_cdx_pcol.h
 XILINX VERSAL SYSMON DRIVER
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 M:	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,versal-sysmon.yaml
 F:	drivers/iio/adc/versal-sysmon*
@@ -31387,7 +31235,6 @@ F:	drivers/watchdog/xilinx_wwdt.c
 XILINX XADC DRIVER
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 M:	Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,xadc.yaml
 F:	drivers/iio/adc/xilinx-xadc*
-- 
2.53.0

