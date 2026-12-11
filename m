Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996958;
	b=YqxoQCbWSCy9tq6j0sFiIpXDPq3sx87oUIzz0vp+W2iUvbHatLovFCOpcL4edC0eGBZN
	 2TcYaOsWoEQ6yF0X5EU6CE2/7HY2YVc6JKQnIsMjlxpv7EWifu3PDJGl892x2aeiGwqUE
	 scrgn6s703P0VwzdOdABvTBuoNfnPF+zrvkqcOBT1YOqX9arCA5c8xc5PhALn2yA2cXn3
	 cNMv4AjYRmDR6SY7bmlUTorOsUcRCsZJzyKzDcMuQSR2LyJ/AuW4NERuUKe1JO3vNHck4
	 zPAz3jgGn1Dm+TPn2zXb9Zs5A+tgeok0oDJHCHFQg84xMJ9a6OT833QSGjulZ12sMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R4sLWJanptUA=;
	b=cJLbqr0bNMgePRj3L/zay1SE5+8jDb2T+GXbTU09bjSsK3ijlSKrChG6Ff+JTCoHSPt5
	 Mnoqygif7ypv1qBxDugeejVjpt1YVUIxpg4f040iIsmDEGfcmxcRcX0HPIXY8OR2ZiyEw
	 QmYh42g98JW2illhdulaZP8Mg5nPcLjLeoR9BpGeAEJfChUs54QV/J+89XDOJv73es754
	 HWFDKTQD/q2yuzFbxpsdxkXe4Bv/xDZXML1U9/Oy2+vf97mKdH1SFpb7oSO63ox1E/tCL
	 TdWO0qQ6ZNJd2MJBnmfuJQGNghJe0AmN+AO4nlskBydKyaHzMwRKZ3vOiUbvov9UxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mantly.vip;
	spf=pass smtp.mailfrom=mantly.vip;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7745606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7745606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mantly.vip
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mantly.vip
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jm9sh07JQz3NtT
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796996951; x=1799588952; bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R
	4sLWJanptUA=; b=NqygDdlzceHCPAN4lVipINqP96hfuECurIdIQcONVDPhccQV
	BluXqAnvPu8lbuSPXUi2ZsEq+NTI4FGgoeVZQ/bHNLzpvWYx/KvgYDaSXTc6KrLJ
	8k2ezb+92PQoIieSst8qYOmH1LSvMu05RDTSQg9Jq90ncyxOPmtXrRcLFAHSlvVd
	YKco/L+mw5pDu8rWefj07Eed6gsoOunYZM3Y0BZokhywdy9ncojB3QfPzu1Qq2bD
	NoaW4iyaL8a7qCym1DTAoRtDbJ16AHE8IYazfnGVUE8fXO4hH5ipi4l0R96eMjPJ
	bvQL0gse2pVBhg3ct/MF4jGZl2rptCY1E31MMw==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id j94NpjJTYGtR for <linux-kernel@vger.kernel.org>;
 Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
Received: from william-x2-elite.localdomain (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jm9sd4PyTz3Nt1;
	Fri, 11 Dec 2026 13:49:09 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: abelvesa@kernel.org,
	alsa-devel@alsa-project.org,
	andersson@kernel.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	kuninori.morimoto.gx@renesas.com,
	lgirdwood@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	pierre-louis.bossart@linux.dev,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	tiwai@suse.com
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Fri, 11 Dec 2026 08:49:08 -0500
Message-ID: <20261211134908.63867-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com> <20261210181618.29458-1-william@mantly.vip> <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/11/26 11:21 AM, Srinivas Kandagatla wrote:
> Exactly, I will be spinning a new v6 series hopefully today or early
> next week I can test full end-to-end on A16 including the full tplg
> changes and share it the details.

Thanks Srini, that's great. I'll watch for v6 and test it on the
UX3607OA as soon as it lands, including calibration, and report back
on the thread.

William
