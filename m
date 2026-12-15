Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330948;
	b=aOeN8Rvg6mYJ8dQJft4+FzEPDdbXLh42e+Etm+JwtQ9pe1kOSmC4Yc55iYoGDh3BBuj5
	 X/98LoWINshVExWvmBmxGml1fjFTR5hPvJnBrCE3va0YxPxCDZ3xRuTBVK/cu9SSY1nwf
	 9aWbB8DT0o+e/EwMgi6ThadGKYs7rH8w6oSGtxhrbDVXvdWianaWuqWuqp3Lm8pspcRfq
	 mkaCKj9v0Br0u4NpvOYEy6SH6CgVQLNRzrGJuzeqE2JYe0IT616qz7caerNq92Za4QveR
	 Zoy9TolBK2/N5yjSYG1WgTeMqR4kONvBYCMCbWLwR2Ib7Bnv8J9PV/aoJPkGUUaisXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
	b=gmn1exwDF7MlfeIXc9WBXRCrYwF6eeUANmomzF3eBpI3DpfWHfrGoOcqvD1K6BKr0iWl
	 c0GLA25rLkOn2jWGn5UjONUlodSeOQbwM3JOYmrKi0RImCLhpidbTxLV8DnxD1tFBcYfN
	 ygl9iZ9W7uC9Mx/p7KXZdYD2muz3zCsD+DNVNpp2CkMdhyXvOrXfk7vOf69/6ONWPKwx4
	 0f4Dw5OJfIp1XVMfVpZVyzWS7BZr43tBKA+KEmYmAQyOikTgk/jj65GZWATqpxV6bntHG
	 xOc4ZIkI/JPsrRkmnq+vWC2wQv7EfGmSPZU/4eFg5m30t5kYm+Qi9WEJ31Iog2Id8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHn8Lwks;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A14606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xl7Sc8KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHn8Lwks
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U8lP2434314
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cveZ06zMKutY1l624u+JeN
	6MwcH9gmkzih1DBskWkWM=; b=Xl7Sc8KJjAHQnEEUhGILRtTmMqspL9Tj9MD+B7
	cBG61CZSzofyzfCe3thlhD7DNxwqaA4zUxcs6JQh4Jax6m+GcgR1VCH0weifIq+Z
	qZ+VsFXxGIlCkssDOO+4YUQi8XtvRvMXdH1QlU4i7idOpjADJsdtOCCevU1kV15Z
	0N3TTrN2pSThul8OT5Qua/mRuQTkeThT7rs8tg67uNQFrBNeB1z8MCIg4/3sloNl
	h7pH6vPCyhK2QXDl0yHCnVZ/P72HOkzCBlCJ2evrQ3bh8h77VYShKyQRhPIwY/NL
	cJVULApstKJbgU+ew/UKzYzpsDr169hKbirKTttBqUSGYIXA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0u7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so8898401cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330947; x=1797935747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=QHn8LwksZR/bJsd7im3C54s7sZ05HC7DumUXc3ESy7GacQ2fFOyHiX3rhYawYWzZe2
         Er0Vw75awQZnSEkyOtBEE5vH0YUA4jR+5S47ibxQYibJZXkHFT9nJCHdBJG4VNqrFke3
         wronu46j3hY2rlYI1ClQyfJU7IYv5aiW3k/jqIqUxtoOJ7Hs+EyfJUkOOOrhzUhWOeg9
         U0qKWREkdYz4mZXkcUITyM/bchQShuGbwpwXoomhgWJtTCjW02V7m7Re8YH0qNorLEmS
         UyKijCvbpz2rb8dGPzbeK5BB+gGddUP+5etvLpAjl/sR7Xm4TW8/LLyUYeiJfIE+WpMe
         GnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330947; x=1797935747;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cveZ06zMKutY1l624u+JeN6MwcH9gmkzih1DBskWkWM=;
        b=bO3k3wsXG9hxvLZv2737f5hP9usR1QJhqUp1KiBB2KL/U5Vl1u5kRpwx2J/kUYL7XT
         0ShLEUgqX+4x5sTFcS6mimADYFI8iSDYvUz2Ox5px70wExtnYemSEHkkUzw+6/F+lv3d
         Vj2sVg5TomEa0Sor5a2r7JLb2DKYlAwPgi7k2uYz1SK51nzOlnk+LqGRvGLS7Lj1wUQG
         bLRFUdo2Lwb6XaSdywBX1a2Iv3QybvDgVs3RZwerazlo7MS7Ux6fW8mcQ44kT+e+51mA
         ESXWtyDHAwCFM+OGmKrVJW9VzSYgAP+Q7tp7QCIL1r27Z7TQU8l1vLXsKf0zBMItQWI7
         G8ZQ==
X-Gm-Message-State: APuU4Z+DtS9ZuAsFxP4AtMlaJg8QIDO94aYP4JLa7Hw4axI0Gxwypmht
	IZsoMLoicqFc+8FR04nhAdTspvefECC4eVjLvYeT4HjRkB0GnP23XurSEveLSPdSr8djRdaRk7g
	THXybxJXNd9pz7Lb9+iqqsk1g4mLggin3n2jj+5osINLgLC17bgNAxpfgVo8NLyYrNPZRH6Rmaj
	IZnQ==
X-Gm-Gg: AZFdTZfTaBLAT8w50LIEETBUAvTT4zQzinijF3KH0+6eXCk0q0PEMtpGoAvBRB2NCET
	ZPXioA0ETzdShBErllXMsk/K5h5j6jY5V61FX313AIFsu2HcVaxGVnWOjw0pl59W3aK3z9Y1MK5
	vRr+YDOtMCWHZD/ywYwreHuBNUJtAFFjuPv4+R62nKkh7DQz+taPuBxcjxr/rY9UtWIFtzc57v9
	wzllWwDMyfz70fr/GeDzFMnp0OHS854LtWMILTgHIuzXuuES+9c4PmnKj833mDjMk/1razlJAEf
	WhMxfVGxC9AVLopVvoMzZdKBghbHwXdEjcLpQz3RkIs+EffHcd0FTxOemHxribsoTNRqqVV8WJT
	qCELIrPlXe16NpMygUXKvV0w1USijb1ghPdKUz6lJXXoeDLs/0l4Il7LUrfY/Im1yyv9IvEspoX
	sdxLhZF+47f227UVtqNVycUH3H
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823841cf.69.1797330946599;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:535:a5f9:7526 with SMTP id d75a77b69052e-55eab5ee937mr156823671cf.69.1797330946180;
        Tue, 15 Dec 2026 02:35:46 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm36378215e9.6.2026.12.15.02.35.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:35:45 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/2] MIPS: malta: Fix ASCII display DT node
Date: Tue, 15 Dec 2026 11:35:41 +0100
Message-ID: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXzIMgmwNjf19B
 /9ztp5GK33clMAa1jq2cGQsOq8ysB25OSnNbVR1z0ReZUxSzzmnVEZ32DX76pRzT9VRHTln8Ptp
 rB9j8sbYqyfq5FOPSK0L+ngLGSRi8l4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211803 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=4YCkohsBulLpWIZ8G3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: am5H8Oh6BA1WHj0-A1bqDM2BTDFVz2iO
X-Proofpoint-GUID: am5H8Oh6BA1WHj0-A1bqDM2BTDFVz2iO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+/ZE4QRxQ0Vo
 O9SsB47FMZxk0ts+Wwng9Y47t7ds1U2aJU93KKQNR7hlazOHKIoYy6D/CLWGIQQTyCOI3JN7xSn
 AblilKgTBrTSZSfWhLU1sco3QX6yvd2x6m6sWtmUhW4TbsPCOx2V1tIPMqs1KWOAJPvrHqqNVNr
 w2NHW2vQ8PKLCtUyyasUInxxwSkKbufJVjK2M/D2Kg8llctYvd4nL+fSbxS8DfL6liWsc3kgK75
 nAMSrCKwGJC+XBj1fyQtXmTzsnbvWbldRAZV9fbzIkKr9OoyBxK5O08+AoGIw6/E+A4d4De2OXI
 FKbIVLqqloYnccF/gzTPNlqBKWEgu0wZ1DTCRrk5cZuXlfglfSPbDbzV4oGaFQ8QFe7fBJhLmAy
 vzabAn7BGDBuKsVRAb6qo5nTIFqb4LNfZATNaqxDDjr9SaKpvT8wtzRzAsrxuKCoSXlnpoIBQFy
 QBxLe1T5dHXvzlXMbRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

Hi,

The Malta DTS probes the img-ascii-lcd driver with offset
0x410, which is the ASCIIWORD register. The driver writes
character i at offset + i * 8, so the first character went
to ASCIIWORD (shown in hex) and characters 1-7 to ASCIIPOS0-6,
shifted one position left.  ASCIIPOS7 was never written.

Patch 1 sets the offset to 0x418 (ASCIIPOS0), as the display
code removed by commit 0b0037490f37 did (Malta User's Manual
MD00048, section 4.1.5). Bug present since v5.0.

Patch 2 drops the unit address of the node, which has no 'reg'
property, to silence the dtc unit_address_vs_reg warning.

Regards,

Phil.

Philippe Mathieu-Daudé (2):
  MIPS: malta: Fix LCD register offset
  MIPS: malta: Rename ASCII display node to 'display'

 arch/mips/boot/dts/mti/malta.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.55.0

