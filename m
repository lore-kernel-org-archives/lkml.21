Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312363;
	b=TRUeZF3bOr05c7yVTC/PmfH76+rAfwaqUsmTdo6jpcOYfGLLJgZ6/TYUrGCAPCYRJxBe
	 uLbbJ6TzbSKhB4Zp4yj3nCHuJVlBbpOT0Li4zQFhhPYJU+g70IlnsWARERf79UtWBSfMb
	 dNuEXPlaE42sk4gN0un+64/xEVbjsvKc9AXze+Uzjqw15N5FTwOV1Ugjzc9iOT9zF9Kt0
	 JW7r9dkqtCzObVUCSU1PHbkTnxB0ThWQqxF4rRG7YUNmQDvxFWGZOCN0y3fDzukip8Cb+
	 DfHaREAMdbKQ3Opi/egnN02Jj7OD3Yf++yXy/ilMo/XdzgnNpOrO2rFGs9KxoKOpEug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=216QWFxZeBL5wiNCzlQRkfS5ZCODADRe3X7nQtgo93g=;
	b=MvaOmJpvP90t+KqBnYv8fJayxIq9tksj2pw4q3YnK0n+HDueBdQbNOIm8exbJjaCipPC
	 VZTAHLJSW/M1Qgu1psEu64qXfNLgBwgyWms6l5xteVQSlOlx0yD7+JUiyJtcxS2ExytnD
	 SISiSe+jiRi2P0jAKXMUin9tspuxwWafw7Sd27Z68doBYss2kwNBEYEc151sd+ZmmTlA+
	 5XC0irjV8TiF8b3+onWs8V85ZcetOHYjxMcn193yv4j9NaWXmapiftf17KS67broLkzu2
	 U3rs4NtcvNfzLgFL2l5fw+S5X0HHeoM5ZAvJ5KPUymWfWAVKg2lgzV23fEVIJoQS8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQDaJlkc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cDbT/6NT";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB71606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB71606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQDaJlkc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cDbT/6NT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Gcht3215926
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	216QWFxZeBL5wiNCzlQRkfS5ZCODADRe3X7nQtgo93g=; b=HQDaJlkcUZ9CAzNd
	N4jzBTa5O+jgLsmj5MXyCDfwQ63v/bcme5L7cCAJj2ydO3KBduwPDgxX+FrFaVAn
	w83O0S3/8lV04LQdqDIWMAwRvEoJTI21XSrRhA9ANyIQT/2OQANLZc7KlESgmmVf
	X2VSawG0rzZclCh87L/H8rZu58Gfv2aKmFkiOhBxnVeJOHP+6P1kiBGBqnhXF+bc
	vQnPm2nDdnR9o/DwtY9u0eCK/2+QD2YUIK1JFGtSZad9f5KECzG79LAz49VKmUEP
	I3jpsA8mnV0RwPAmDgq9miwIFFSdmDSmxFgsQJw8z89VRGj1FuodTpKf44L+k3o7
	uaa5WA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsg0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:26:02 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso463860eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797312361; x=1797917161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=216QWFxZeBL5wiNCzlQRkfS5ZCODADRe3X7nQtgo93g=;
        b=cDbT/6NTYVCs3/Ifb50bgvDE4WGT5eyias1j3s4zMGXYgU93aBNFNqVAP2fr4ap6dz
         7j7o3bD32zdsrXxALbfELk2L9qyrWfnGWdq3vBqEbje+Rto/nQDmwAj34FpimiTxZmWE
         SQ6OIDnAtk/ANWj+R22huKDBFv+qcfvSVxTRyKU0sRhsPFnymSri0CD/CS/D2z2UPcJH
         zvHw7gkSircAWVlNkjB+WSswnEsIy9bC6iTaG6IaO8I82kNbvTu9Gq+wOSG7RSyy/t0y
         MpbBlXhakzo9l0+H4xRcL3L2r0m7tMFu+/VDNOe9y0n1nCmibzGkjkV7TdayPXc3jcNW
         fa2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312361; x=1797917161;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=216QWFxZeBL5wiNCzlQRkfS5ZCODADRe3X7nQtgo93g=;
        b=OiyCgKzdz4hUg0C0fXOntlv81P7piQFqrV6nPsm9rC6wlilqd2coy6h3qMdK6E5qvH
         nGkfK2yT5Ev42LASlL/qF+Kgs7VLiuZ6TdXEz+QohFyBQIe32tMeuPxP14hGjGcGXgEg
         8NTtEsI3uxP6RS0wDp1OYDD0fX0pBsm/YQh/4n/SJMcF9ObW8CS8b9Fcjoxji6iRP7NJ
         RdxkjO1KE7gBomzLOlU4Hkro3U+swNS2VF/Fvycxp+hAugSlXxoTBPFJv0jBp1oYQ18u
         iczeT5ih09onMtp4y/VdgDXTv2TAKQi79IoEMn17iLW09jPqgdk93/xFdD7wOxu6BDEv
         wkYw==
X-Gm-Message-State: AB4q+uFdVVjU0SfXQlO1CRGAkJ4oLB/a1M76DaMwk44zlIptIDPkfUiP
	gbuLJ1+swpN8c45yxLgp7NhNfB/r17XgmwEioI6dc25j3u3Innb5Ol4h6cBBQACuLhsa8KAbkMW
	f8w3Qz90opgF9ChzDoaabJLWmOZYZp2/R2oFi7aOna2OVsj0UV/V1u3F0eTX58EnxjOowChEwIH
	I=
X-Gm-Gg: AZFdTZel6POayfaf4GSTYm6eWbZ2zipXM3idqPtJFfxN17AxRki0V3m3gOfQ9rAMuZ4
	0mG1ulfbJeVqdUl6IVELkcQpKngrVwtcpr+QB6ABo1v9V+cNTedrtbZLrF8s+OxhqqZNj7PVpmq
	TiD027F6GtOc8/882XJclcHb9yRRmy2p9jwqRyt5IToNZLpfUV6wnRf+3pqcXEMEtD1usrjWKTm
	m17Kgv5YpIxvcz+qN+MbklwGa+7aGwm2Pziv+m2ksBAoCdjKP28y4DBBT9HparnHTSVo/iNLi72
	CGaGtgG2GhuXieuHqBCXZuhUF8iZStqniJpqF00yGGQsPNlObwQlweolFMavCGOCaXoxCmDCM6S
	vf85fI+GJmBMcD85/F5e9SBfFTNtID1RJNSIXTH+a6dJFB1As5gn+Kl8HRJ7Rbu8=
X-Received: by 2002:a05:7300:d09:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a40ba4a28mr1370637eec.27.1797312361392;
        Mon, 14 Dec 2026 21:26:01 -0800 (PST)
X-Received: by 2002:a05:7300:d09:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a40ba4a28mr1370612eec.27.1797312360772;
        Mon, 14 Dec 2026 21:26:00 -0800 (PST)
Received: from quoll ([159.192.26.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm1953127eec.25.2026.12.14.21.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:26:00 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH v3 2/2] counter: MAINTAINERS: Drop redundant iio list from drivers
Date: Tue, 15 Dec 2026 06:25:25 +0100
Message-ID: <20261215052524.53786-4-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215052524.53786-3-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261215052524.53786-3-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3730; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=Br/Ec7ZYn/0pKUYVEsw9uuIuxgWbXdH7fqeCpiI0Wos=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrIM9FKpKalsuOjaKtP6ENhJVVek1s6QhsrgIlY
 GJrCpK3QEKJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayDPRQAKCRDBN2bmhouD
 1410D/4g0TMWGoNsWtVJVE7C6+cApuyhTJGyjuK3omikW0Fo+CnNuFtCwyRwZbJi7mw7yHVH106
 AMC1o2LwFaBExGYEtjKVRCSLxYdKgwQTthruAEf41dVFKpkC5a4VnX0VHpGmKCeBaOhAsubiTUR
 oMHhKKnoscFGMb8wOIm3EV+0si7FSjidw7g5Ql1MExmV+CopuE0lwS6PdODa6P61Q4RteobEOVi
 H8Pr+lSkBPEvn7BryHD3uQQxXYXp4346uIrT5eMIIJB9Pnc+6Jz+i60Y3z/zjtfwHnPZgr149i9
 fcn+7/lLmCXbM0B9R5L5d9To7d0iUGvL5gi+stMRcMUklPV+f+Ebix7b8jvpua75NmdHX2uDJTX
 Z8SybpWqElUE9KGaRfTjCzFgH29qnK3JwfsBUD3ZNg2wAk8uKQPlMA+utr2TPN3cWQCsgK+XPI5
 r40RE7UMUX8nHr7uP1/U2H89UgwWTNoWTpGgjuxJjSHAj8ZCp6IDgDw8QL5xiawfCzopbi33K6K
 QPM7YXwYr7Iw3+lLK0yoR3wTmmzDIICtSUwwbJM4+csp/113Znzw2kVQEdt637rMb28abBWdngf
 DLKsIre5pX4Fh3wiThTVjkxnBa198LjdMD3INyIMpuKeDg9D+Ma5B7cXeEnZc23BKMbH+x5Xvei n13sl8sefbqfzyA==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfX0sg+6omdgP8i
 xoY43TtBikaf7DyDv8pG1zFTuiggd3xwhhudUqEF1GlP2hv9QEahtu/KFTJsO4QXLJ9LNSNiz9G
 8x05ff5so3zpnhEg1BfEWFigwiFtZNc=
X-Proofpoint-ORIG-GUID: cyYcTr7UKh3RgxfK6s2TKm0MTIPM-C4l
X-Proofpoint-GUID: cyYcTr7UKh3RgxfK6s2TKm0MTIPM-C4l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfX2zzbrsXtsXjQ
 GPFY+OMraPa9ltmILYoEOGu1hkrRa33U5nXbK8TewoQuvRmfpLQlfFWW6dbku5VooVUy2El+Sv+
 1QWzXVLDTSAxETXEF98lMY6Ap3x6XYNxtaK2zalnM2NQUslyF/wyQ6hQd2nCXNxuo8W2I9JwxJk
 pO9ZqgVcGdaiH2En3P1fJ0Ww7cHlf9ZEsPQSLtFutfFlSNXM+Xgw2AAMj8CFUYpDnHoGTfpY8si
 GJNbUlJN+ENc3y5p9N1Np/mjoL/TOpeBgQIeWWuYCcEDmvrbf9M2AMTqEJh0oPD17EXtyatJ1fh
 3uDBlXTom2QnhK7HyOCqXM4MarLssR7NV8ua8FoXPLjaVBZ2SLx2JGBJKeh7iE3AF49X+82QWyn
 lHQZf2wseop7FJ+HGunN088Lx+D6dggyNYiQer3LS2mbSVFgeVvjOszJJ0nb1UQCZEARRh4/YVL
 lssNcrrX+hWjcb5MPZg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20cf6a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7eV0WBx7AjGjFx9pUeSXNQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=JfrnYn6hAAAA:8
 a=sozttTNsAAAA:8 a=IpJZQVW2AAAA:8 a=WZHNqt2aAAAA:8 a=zhV95m_SOfB0adBzs3gA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=IawgGOuG5U0WyFbmm1f5:22 a=PrHl9onO2p7xFKlKy1af:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150021

Individual driver maintainer entries (not subsystem) do not need to
repeat the generic subsystem mailing lists in "L:", because
get_maintainers.pl will get them from the subsystem entry. They only
need to mention additional lists, e.g. SoC-specific ones, or list the
IIO if it includes any file pattern not matched by the subsystem entry,
like driver-specific Documentation/ABI/ files.

Having the list address listed for each driver entry is noticeable
duplication of data without any benefits.  Better if entries contain
only the useful part of information.  If list address is ever changed,
then less places would need to be updated.

Change has no impact on get_maintainers.pl output when used by tools
like b4, but when used manually the output differs a bit:

$ scripts/get_maintainer.pl -f drivers/counter/interrupt-cnt.c
Before:
  linux-iio@vger.kernel.org (open list:INTERRUPT COUNTER DRIVER)

After:
  linux-iio@vger.kernel.org (open list:COUNTER SUBSYSTEM)

Acked-by: William Breathitt Gray <wbg@kernel.org>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

Changes in v3:
1. Correct counter DT bindings dir path
2. Ack

Changes in v2:
1. New patch
---
 MAINTAINERS | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5891bd4004fd..46411eff497b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -250,7 +250,6 @@ F:	drivers/gpio/gpio-104-idio-16.c
 
 ACCES 104-QUAD-8 DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/counter/104-quad-8.c
 
@@ -6983,6 +6982,7 @@ L:	linux-iio@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
 F:	Documentation/ABI/testing/sysfs-bus-counter
+F:	Documentation/devicetree/bindings/counter/
 F:	Documentation/driver-api/generic-counter.rst
 F:	drivers/counter/
 F:	include/linux/counter.h
@@ -13354,7 +13354,6 @@ F:	drivers/video/fbdev/i810/
 
 INTEL 8254 COUNTER DRIVER
 M:	William Breathitt Gray <wbg@kernel.org>
-L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/counter/i8254.c
 F:	include/linux/i8254.h
@@ -13826,7 +13825,6 @@ F:	drivers/ptp/ptp_dfl_tod.c
 
 INTEL QUADRATURE ENCODER PERIPHERAL DRIVER
 M:	Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
-L:	linux-iio@vger.kernel.org
 S:	Supported
 F:	drivers/counter/intel-qep.c
 
@@ -14033,7 +14031,6 @@ F:	drivers/interconnect/icc-kunit.c
 INTERRUPT COUNTER DRIVER
 M:	Oleksij Rempel <o.rempel@pengutronix.de>
 R:	Pengutronix Kernel Team <kernel@pengutronix.de>
-L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
 F:	drivers/counter/interrupt-cnt.c
 
@@ -18617,7 +18614,6 @@ F:	include/linux/atmel-ssc.h
 
 Microchip Timer Counter Block (TCB) Capture Driver
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
-L:	linux-iio@vger.kernel.org
 S:	Orphan
 F:	drivers/counter/microchip-tcb-capture.c
 F:	include/uapi/linux/counter/microchip-tcb-capture.h
@@ -28409,7 +28405,6 @@ F:	drivers/phy/ti/phy-ds125df111.c
 TI ENHANCED CAPTURE (eCAP) DRIVER
 M:	Vignesh Raghavendra <vigneshr@ti.com>
 R:	Julien Panis <jpanis@baylibre.com>
-L:	linux-iio@vger.kernel.org
 L:	linux-omap@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/counter/ti,am62-ecap-capture.yaml
@@ -28417,7 +28412,6 @@ F:	drivers/counter/ti-ecap-capture.c
 
 TI ENHANCED QUADRATURE ENCODER PULSE (eQEP) DRIVER
 R:	David Lechner <david@lechnology.com>
-L:	linux-iio@vger.kernel.org
 F:	Documentation/devicetree/bindings/counter/ti-eqep.yaml
 F:	drivers/counter/ti-eqep.c
 
-- 
2.53.0

