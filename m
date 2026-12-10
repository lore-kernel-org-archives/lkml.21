Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899293;
	b=qSZ0r68rVKWjUZFQxrq1jGcDPJKRRRua05sED66f83ZOXZopeBCB4ejIkHGInD992pvY
	 AZlB26XSoXhaddRynCFqwFj55djtQF17ZUX7WZ00t+jsqw+zFfU9SoegiXXlIp2beKN33
	 4C/ULN+4doxlVds4QzFd4aWCawJD2I0DfHb1jnBQDN8C4j7uwCrl4TJQL2NI6wTwwjBrs
	 hAaDxhk/XuzH1UXWQxl8Hxj9Tov6/VgbGHBR9Q4ozW4sJNg0T9bswctjvcQF8kcRGhqT1
	 4i1afZ6vKQrNO8h9awTBmbo2LXQF2ALahTwrrquA8tTa12Ej6TXSosUzuBXEI6hKDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
	b=aRDOFOyqjRIvlakUXw7qOMKDOOzN8ZdXNx68rb8pEWbD1qSlgQCkm8Sk/ndikvk1Yn2H
	 n0kYSdCC+d9cm0LkbTictzNriHxQ2SIIsG39etmKBCZj7GhgxHSN9Aj3BUYomCUzknFRW
	 r9+9kahx1z7KfxsFoLGZYIhpIWsCScHbomKbB1sqs5iNFy+1IvRhesLMCvcU/e/DTzPz+
	 yRLYxR2fprPpRlL/ztpNeNU3WhbkesIJd32U9JSRceI7GkJhRgn72VrEDsV/hICY1jfbQ
	 kuCrYWk8L1YO+gcHvOMs9+CQ9o6zPv0mNwx4zbCHH7/ZePxPhoFVHahm1jdW9V4wnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D4AR+7t/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwJOZOt9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C490606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C490606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AR+7t/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwJOZOt9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8K1Hs513212
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:41:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qABfgGm8Khz
	sl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=; b=D4AR+7t/Cbic7vNICtzSniMKMCK
	l4fBOZF77XcWGWB0c2VJJW2XWGlb/rDTWL0vybUyKZzwvUvoMRW37WcBfRiUUcgz
	G/p7pQvwrFMjD0d64fZMOcaLrKR5+5KIaD75mZDHs8RKj5fyc3hCa1LARo9uDZu6
	72WTRdNWJX483hT4VcSt8w5GhYimGky/Ht+9NZMAZD48gByasJXK75o2dAz+U1B5
	lnMQ9X3qYKS6zraWabw9OswqHjS7PYSM0CItiiM7X4f+iOWIt6Zb9vbuM9pV5Pqw
	eLtZRt80tFi7jrtbaGMNwm7klz6PfBms+lonQb8h6CtASiKxHM1Cggl9Whg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3c6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:41:32 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso390991a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899291; x=1797504091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
        b=CwJOZOt9VWjy0ucBM8i85ZO2ZsvTpVqmybd75uSQMeGmlHRZyY5K46lyNMD9Q/1VKb
         d5sswQ8vW/DLzuY2bm+TNtZMbtF1CCi1RomtAO5sADAnHFjlO8PqBv0yCkv1SFs91evU
         IlJ3qHYrapJPiJd0EbTnoLrfXEnWq1PmqNuqKfDuqAI1J/iDkoc8SioEC/LDbgDG5GGw
         1+cGC/8K2K4J4Oe+o13Utgxj6LUgvGgmV8xXNGL4n3nmDFAF3NX01fbJcw40GY2u6W09
         BXiyQOg/pK1Ngv23Ld3RxZdguPA+bZ21gAAQVcaGE3kCBdxPv0Z0op1InW37y4toLchq
         n51w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899291; x=1797504091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
        b=DDnMyLbZEnVr5KfMSmN8R5Xc+6O4B0y2U0dGUmL3urt95xY0UmdQXD1oXTCwmx5b2/
         IuKwC9fDCz8v23Fc/GLWGIUwCcgWYCndxJv0dIVgr6aOPK1JIwCDG9qmDzoyuQEQP0NA
         soCegGqESuflE6kF0ixJiw+/vJyonNi7ZAuDa3sAiBj+ytWzC0mXyMqCJxyhXBsSVwO4
         2ZyWlcHTmoQiwwk1R9Vl/F7NLAD1f5bAy26p3nV+wu01Qxd9C8MtmDcCeOLP7sdTtKN6
         dy9zCRB1ltSmQ2cRn7iWb+0TqMTLdy1jKN9jSJdgeyqHzl2GgdmUjT9h7Ls9tm6kplny
         HO3g==
X-Forwarded-Encrypted: i=1; AL+hErGZl0LfeVydsmuHtESArx6ZE+a1XmJ2L1FFE0ZnmV49hG/doQ+ha9Gc0IUX2iVIR3t1HqnXWGysZAbPgps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuAmPhHdUbLmHjmI0sw0RoqN1DM+k68wqcYLmWWycucostxU55
	lJ1bp0yMNqVlbRp0Mle9m7UwF8btDuq6NoJ8gHRjCDTF3f/rNbsnm9lz7Sz69HKwpmMckyRFckv
	tkwCaYcRofOOVPACFVAgMM1EJODjRVnV30/knFbWOriPCPKk2l13mMEGJtPp2SRJdzFY=
X-Gm-Gg: AZFdTZdH3lVUCpJO62P2MJ0jLBhz5R6G/Fz9XXnUwDyducvKJ0D2iYpp5wEA1yWnPlw
	FZlGxGUuSJnnf8NwtOvRJWOpCj9L2JBRZskIcJwQLdbjasFkooRs2QeHQUWtWT3+gmborkJlSW9
	cOz6GsCLST2+I+gQxnoiqPFsLZoq4QE5o/StQcU/eX9o/l7GE0UYL5XAGpUTJXeG520dXYDMZTQ
	mOP9+2vgaFiN6WmKjcz3XArvrB15ku/Wgj/3B8UwIUmb/72mFH79OzMls4nR06gLmAahZmC3ge/
	Ov44axS+igbD5VZxuytPe0BJfK0etudDhO9mhUsKnQGHgpIEvtMNSfWZK0mBRFCb/kPYnOvPphY
	hCjwNUuoE6RRjt6XzHZOZlp7xfc6+zr4dtvEgdxfidEenAXg5LqWwM0KhxsJUksbGMmzvE5Np7C
	TN
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr5336260a91.43.1796899291161;
        Thu, 10 Dec 2026 02:41:31 -0800 (PST)
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr5336230a91.43.1796899290501;
        Thu, 10 Dec 2026 02:41:30 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40a6b7sm3645905a91.12.2026.12.10.02.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:41:30 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
To: Chandana Priya Salva <salvachandanapriya91@gmail.com>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Vaibhav Agarwal <vaibhav.sr@gmail.com>,
        Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>,
        Alex Elder <elder@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: audio_manager_module: add trailing newline to sysfs_emit output
Date: Thu, 10 Dec 2026 16:10:56 +0530
Message-Id: <20261210104056.3921088-1-ajay.nandam@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
References: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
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
X-Proofpoint-GUID: RrdQpmvm9p-KjIl3fFFRQRpfzRvRsMA4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX2sDYPgCsIzIJ
 VJKrokmCNYPjPWdqjVFkl8Ijzjd8rC+otswnckiDzcP1vL9RbYXgvlSuh3nqq3lOYLKkOqUXW/l
 /lNnuUKrsE7URJriInaxsWi2VNA7yAY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfXzJbrNoWokxNk
 SGr9YUZR8bL8JD+1eZxcrw8AvTnMy2+x/WHMRS9Mki+EvQiZmAvoXpXstBNNv/fPBg8sBCURT1r
 Odr8XzzHHwP705+ix+lONoO/Nm7dvtZvuXxblFyl0Y0LRrQ0eF0MbrOM+WSywWFRMUQgbPfWtfO
 7l1KiEIcy69eB5iwuztvYd02kYCk2/S9nQHTu/WzDBsnngK/3FzOOeb2CiPX2UvTAXKvlObIrnV
 N2RXC6KhQ03V6BRI4rQynj5k3f6bZzpHMcJNlWq3wyO4ub1cXya94UBOgkN0taOxSbcr9lqgYp5
 AhUE7wYRoKvGuN5bKjdQhxcv/vdyGDI9OD7z1VzmGhgyFB/nIDd7fqP+CwV2xs+kLLD3CG2pfAh
 jwCVuJYmbktNP3ZlV273UKwkwqlhN2CDYWi2XYcoP6BMwAAow3uY+DamKKyorfxXeX/tlbb7JGQ
 ven9TIW4zkvwpWqSQ5A==
X-Proofpoint-ORIG-GUID: RrdQpmvm9p-KjIl3fFFRQRpfzRvRsMA4
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a81dc cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=18__QfIhRCFafleQBZYA:9
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100042

This exact change has already been rejected a few times before.

Adding the newline may silence checkpatch, but it also changes the
user-visible sysfs output for these existing attributes. So this is not
just a mechanical cleanup.

Please check the previous Greybus audio_manager_module sysfs_emit newline
threads and explain why changing this ABI is acceptable now.
