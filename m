Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626216;
	b=opI8Gz6D0qNIX4zVoSa3QO8heO6rk333EJDruAGpbAOB/5jZ1STzwEstnnu4U18dGnP4
	 ZIekstgGP3Y0ZKjSkorPIRPLNdWgbPXK5LZgS2jmmfLTMdhf8JS96Htmf38MO3tGB182w
	 QAawqQmCa5rzowcUGeYP/34YBXhD3LRfx7npi6v82I23qRdYLDdQT2LvWWadgD7F80VFM
	 1yewWgpMUZbww+rG5ilurTiaTsrzPEg8YaBjeZP3YD1xflQj7JdykNq95znL/4QOPGEFr
	 xRb+z5I91qYytUtSMG4hHw2EdcG10khb+6Qcnxnj72CBtZaH3jRUp1W7lR38Bwjy0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626216;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OkZX9ixVqM61TVQtlxWDYqAWha/TjaZtHGZ3cY14YkU=;
	b=pcrOZhYqW1UBC4Jwf+ijY3FST/sN5sXtceLBRosVZB1PIp+oiurB+FHGb7DJh2UIlmFV
	 V2VX5K1FYvDzIczpflbhfyUaaUpH4t7wz6tkYw44nei7UWbMO47nInzT744J0bs0OTJKB
	 2XYLbzuYQG8Q6v2Z68vo4Rx8I4FFImTWxVgKHrFuQ5W50AZ4Y1tM4tzJW2MkuxHRFEIhN
	 9K/gr+BZfxCf5Ls6GHRbjjbPdTKS9RzcEveluKo2KBEsAzuAxLG0XC42GJbBqDJGXHuWq
	 uzECovP7iSdM+vWJi/Sup3vfLBZ51YOrAaurl86Tsk1mvamPidWWV+WV3IA3Aur47QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o0QuczKK;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1038F606A68A;
	Wed, 30 Dec 2026 10:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1038F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o0QuczKK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OkZX9ixVqM61TVQtlxWDYqAWha/TjaZtHGZ3cY14YkU=;
	b=o0QuczKKCZmymsVJN8wGidcN75sYTLreFD4an0S7FEZy3/IcefCv+Y4m/40gst
	hijulq0Sv5wbL66s7iBcHkM3vaNqIqRSijpwlMJM+CwNs8TO0kE9bkTp+juMySY0
	MP7AgPwYI4EpdK1LSk+cBHVHi4gsqXO86VD69CHoqlPCA=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnXHiP2zRrsmptOw--.46747S2;
	Wed, 30 Dec 2026 18:23:11 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, i@seaslug.moe
Subject: Re: [RFC PATCH v2 0/5] [RFC PATCH 0/8] arm64: dts: qcom: add Lenovo
 Legion Y700 support (RFC)
Date: Wed, 30 Dec 2026 18:23:11 +0800
Message-ID: <179862619126.18660.13549816718039557597@163.com>
In-Reply-To: <river-v2-12-dts-cover-20261228@163.com>
References: <river-v2-12-dts-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PygvCgDnXHiP2zRrsmptOw--.46747S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUYBMNUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w8CBms02481qwAA31

Hi all,

I am withdrawing this v2 series from upstream review. It contains only
follow-up changes and depends on the unmerged Y700 base DTS patches
authored by Jiekai He (ShioUmiusi), who will handle the upstream submission
of that base work himself. I will not submit, re-author, or take over those
base patches.

I will hold these follow-ups and rework and validate them against the
appropriate upstream baseline once the base DTS support is available.
Sorry for the noise.

Thanks,
River Zhou

