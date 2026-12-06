Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551571;
	b=ES5Tos9P1I2BVZaI8Tjuiso73q0C5YA/xfY5OgWkzIurnqtq9mgej8XZpl+KuqDxZNQ+
	 T4qMqFEBA713ENXF2RUGqon7EoN/4PXhoJsParvGp09YW4lh+IRttYho6MWpMTxFxmSVk
	 E8h5EyKciuX/LrJKGeA2ppEtHMKYAVfCFajsDHyGzNRcXSERKEWelKRhZkQct6g2mqQXl
	 ymQhVxXJl0NMENyVWxxL7KATnYcj0untDUgzPsGKyxfvHu6r06h8TAl3hROM3h1B7GQUt
	 rN3XEbwFXdr+l88G1pWf9GnSXuHAbahfBudgxhHFNSxyaCmGxmJgN6611YtzUvIJGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
	b=GpYi+ZBoJT011bE5VfcOkA2XmrRBp+DyupGa7IIk/M1Bq0FUGpWkfvW/EBh2ZQtSyAzE
	 vbd4iudsqDsZ+AmO4ANzVAnPrJNy81UcI8/PkZqFzq3/UF37tgHlvItdtUs8AULO05cNR
	 AaD0zRgxh0kmgkOzZceat7Xtp8gNlZXhXDHWUvjtcKVvyYorVRL4xMjPDAIcwVWLXmhum
	 BXNzD3R1MNLS91tm7TchXQZfj7Ndy59yeTnd4UrAeQJTXQxq+BXhZD3lswbexlT71NaD1
	 1tfZzfowCqbf75dYpH1H3DL6lk96hZ3CsNuOd0/+7XG7D5cifnmvypmEFkcCS1htdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9tqtmK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/u0rfHd";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB03606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB03606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9tqtmK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/u0rfHd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a8OV4079783
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qRT3UqBkD3Q5r13n8ozEiC
	h+SbIN5hNA57MIGdso4mI=; b=J9tqtmK6/eA/kjn20W3BN8l1crGHz2mUQ6bm5e
	kQrnZ5tofKaLLSqFPJPDTvKtlDJRoNOYfGlcyOkJxBdHXZGqpqORQvDWbiXj/tWh
	vFMIvTAiLqlOYNPhBZGsDQfTksQYPmvg/WJQ+/17m14uecKHiDpE9/YKmCOLaNvT
	f9YWvyIvXDMtBNSF0cjgbpGAaG6XZAZiZPjLd530t6K3WidzsHpYPJKC8vgh3nB4
	T5tMgHTkYRtK6f3FCHXLcnR7gyD9/BItEjC+KgkOlM6iBA0BRCPg2VMNy+MqDy57
	o3juwWomC7H3xwEG6fv5JG9/dYzAEpojN+52mrKreXBohJEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc39yy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:06:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so7219695eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551569; x=1797156369; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=O/u0rfHdlDxumodFVPWJXu9u26E+mZE15G6WtXHSkCxvA4/rYU8l5TPKeciGe9/tX/
         0hoD7+k9VEKRrx5J7KBM+NLQPrY58G/nB/JeKF+Mz+qDaWiBl99qMD05CoDPUA8VA67a
         10BFiYgNS2Lfi9PvwZUhohQyjBgLCcTxBVe8USoIvkfQz5Q6GSOQ1vYQPw8cC4CF8ft9
         AMPrUoNKIBe54HMzX92AUVkfHdiAjE6Tf5Mfy2sc1GWHmjmzI/at3bvYDbp/dtWhgwyx
         6+JD8UELss7BG5Sfjytwp9dZdmwDpqW5+HkwzD3i4WftQaDnYDxY4LhSAqwbG5diwvfk
         ok+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551569; x=1797156369;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=vvqExKoqNNFt7i7jzjG6mzZzM4CemkEBStAhIchkITEN2q8RBbiYFhyLM9AWIA+ZsA
         dbr0MTVwzj2Q/W79/Vqc8PNT6bNd3Xs6+NEtDoyA5fQgtLkuyKjbOHcSJ9zFD226cCsn
         ImaNGbKMEGSnp2FlbkQn9SKv4kwVpbQ3QHOGiRRMLKM3lf4lL/Axk2EccL1d09oln/37
         DfXBMEL/1Iw1943PG7cg5Gz2aCZIjIRUfECL2+8Wv5DngsNjh94bQV01nCxHlQuQUXGM
         gxG8nRbvmcM9crimoaBxUuiwMp5lywSmdwWN7Bq3sAloGf68DFJDgfkC+OZdvzEbbH9A
         pa8A==
X-Forwarded-Encrypted: i=1; AL+hErGylzs5n7UFJsn54MU6XRiyQBfStXQ0K8Y27wbalTTwsFYGlMsT4lQRa/Sf/l/tvNR6XOeQ03QmceNvq4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZEjBtPmpaw7JZe1EFmrikbMwgyDok0g0N7HAaPHbEQwSBi43h
	YXvjg1qMBm0D+9jj+bOzied5LHmkQNbzMI3QJgz2gH0ZEavvKLbcDgWevMTt8dzAbsVT3luURtf
	ixXJBatvbcuQK3PpAPTD8jEH9fKXPObfOI4/C+UrooYQWwYeBD6Z/K5b935fZAORqG34=
X-Gm-Gg: AZFdTZdmGYds/VFjol7/gi/sEs+pVHSGtB+xoU1ICV+ZvNpp7rIddqv1pyj6DRtaf1k
	hUH4CURcihtC79TVXPuRk4U/K2N5aJAdV+27WFMN9CxzgQ1Hy3f/mlNvHqAhEiXVcWP4PiFIwVi
	kVwX2tyhvZ6vIzBKgWoSgZgTm1vaIECPxMxgNWnbyrt08DOj0CLMCiW0ivBvZoWIfqfKt0zcdyb
	iJlubtfSUNOgulkBUHAIfqONx9AVxi9Uh4ODq1H+YCaV5s1mUtgTeWFgm2U937lCqCAA/UQdgUi
	VBYA4+Uh7ycazAGmWYni0QfxQLOuA3bjfg67kxwcyaDPbD6DnRp5PH4zEKTfUNTgIZ/whetjLbV
	qHFwuiCWDZhlW5w27KU/qBKJ1iBlc2iIppzJksr/LzpygFUehxjB02rVvWXBOzw==
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462843eec.41.1796551568980;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462814eec.41.1796551568231;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:07 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Subject: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
Date: Sun, 06 Dec 2026 18:05:44 +0800
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2TXQGFB+xXAo66JrAtRtKSSEf
 7eIxzeZebOCZxX2UGcrKEfxMg4JilMG9LLDk1EeicHkpixMXuIsDlU8RYzoglpi5MXZYR9iRV1
 bpqi7XQ0khVPuZPnp783BfmrfTGF3/hvKnyn9hqMGrfWMNPa9hDqL1fmCSgaabfsC97PvYKwAA
 AA=
X-Change-ID: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1221;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=uXkIrLkr5pNd/hIiwffu+Ku6xD58x8OoCEP0F2Mymj4=;
 b=8KtI8RTvjiuCHC9ZEAsrCju0UjMdquoEhiVR7u50VAQioYIQUefFo1JcU16XrJVUjtjx5a0tA
 A6k/Psnx4/MDXCn7TFIVmDxxOfk32Y6xm4RPQoxjJGepunjtmnnVtUG
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX/SVl+OcfQpPB
 uFqQ7LtjOgWj7wL9KDlNw/fPePUlYn0h5kUCjpuEtR7Sd6M0URVunSijw3+xdqkMGc2WC2NeT/6
 2neuWVyB/B63lVHO8/JuuIP5M5v4fQM=
X-Proofpoint-ORIG-GUID: l4K6O5VDRTes4Gw96rBtduo7N9bvTDal
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXwCn14j+06cBu
 KC+xhJQhUvQKdVhOkwKWipWFyy59T3tRg3ZGHg3iybKoTgMjaVeeZe20Kfm1kj9B/pj6VsZfNdn
 h6W8nx1Inef7qb80vY8peMZueCD4VcP8UrPOKtmFZId4qnSKKqcFFrLRPO++1ShMf39CKU0GruH
 +XO2WwTruwzOq+GQ7+FukXL4y7BVjBodds/IjK7d4lPgDsWsI4NWYiuny+/YeYgR3bPmoCweY5P
 W7hp2bpE9sedA9a+0D/wIUHOuYM0F6RIb2xQENyfeIgn/vy5zx5QswY5kcHBAHAbSEVcZI1ybfE
 jET0D8m/lAbfWMLerTpDQ1o4s/lKyw4tuGwoF7qH3wz1THgyEuWWh8xNk6JUqOxP203nXVXLy2i
 DCC7ApcSoloh+grVjbgJkCcukyKa81BF4rJPNFYClZd9YG6pwgucGqE9qckfpIU9MPhtTOMfwBC
 G9ktHvikcNEsUz41HwA==
X-Proofpoint-GUID: l4K6O5VDRTes4Gw96rBtduo7N9bvTDal
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b153392 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ZlvNzxXQ60koJzHj1eMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

Fix a false pass in the vector CSR selftest. On hardware that does not
support e32,mf4, the test can mistake a SIGILL stop for a breakpoint.
Use e8,mf4, which Zve32x guarantees, and require SIGTRAP at each
expected breakpoint.

Check that SETREGSET returns ENODATA when the tracee has not enabled
vector state.

The existing vstate_ptrace test checks only the first 32-bit element
of v31. Add a test to write and read back all 32 vector registers and
verify that a header-only SETREGSET updates vl without changing the
register contents.

Based on v7.4-rc2. Tested on SpacemiT K1, K3 and qemu.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
Ze Huang (3):
      selftests: riscv: Fix false passes in vector ptrace CSR tests
      selftests: riscv: Check inactive vector SETREGSET returns ENODATA
      selftests: riscv: Check vector ptrace payload and header-only writes

 .../selftests/riscv/vector/validate_v_ptrace.c     | 175 +++++++++++++++++----
 1 file changed, 147 insertions(+), 28 deletions(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982

Best regards,
--  
Ze Huang <ze.huang@oss.qualcomm.com>

