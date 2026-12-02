Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=X3oPzGQnK7UStppOQZfAX7+gE3xMQkBfiP97eghWvv72zgyy30XVdTcDPA9HVh0zwJH6
	 6lzcHHrly51NcC9lcA1UzAx8s4by6iSVtJVm9rjo2SOgT1KVsBYV0cASfhz/tRmNNGAxf
	 bmv4+VBLshtUrh/HLIQ093rTNPNH66GVr8MMT/Lanp5prOkfge/LINe6ou0YmF3h41v4h
	 ck6eWmiHTLhLcKT21a0QECSozkF9tBP1lmDgQ4jd4NUDP9XDDPLNRaYWFQfZ+a9OGXV7N
	 cT6x/plIpIZUkcREwy9qi8zaEtKzb6abbU249ZYTlveWZjIQaEsfHYz3ratVtzJkFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=OsTpuzjTZP7MBVLOFNxIhM+nU1U1Cdb+5LOfCoinjsf37aWe0KPndLxrwSMGaJIimkYB
	 4KZZNyFU6BdtNeOxf3dw6IokDl2n/GR+bICuBZFh4bYlS5G2QSQqbTGZqtGboexDCwPvp
	 Nv/qDsVkAPtJTwDAIWzyJU/aakXEOcAxCeKkaDJAk5niNkwne7+WqAODIlm+771NxTxSK
	 DgNrlBTRRs+JwDqTmwggbSVAKd+3ccZ9oXHD44GPmTMdin36hY9D0eKMrVxrxSCnfva/k
	 CWhz1l0xx8O3xFGbWqIAxXwYMcQf7gUUDormsbZpj/u1uFtiTnSKHcfx/aPAGVqZOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84201606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84201606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5981c4834so49091707b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=jHAJFQQWxLFtQdDFN4XLUW51K6RjIaFwv82Z/XuN+i8lgVfRxj/mxMJxRPN7rEgTMm
         KfPhGwuZON6l14Jo0lKhVZlb/P0KcluE8OoKCtfn/r/TNZBoUOInlFcUZjR/XO/Tmh1r
         jwTVDLGuyPi+r649MkpLoMwByeLOHzoCJIluM0unafyMzji3momfDBRQ1H7uMn40oaUX
         tKE03TzmDslLU9MyRTjMNfAOFu0BoZOQEPVh+RrhjUuxWudOU+iMzZaOWX9cpr0DRxoi
         G8BTXwICTl1U3ODGdJrpF5AZ1QBgbz0ArwUWRnLMGN0WS7Xhx8oHCjN8Ghm2/p2Yne+O
         igag==
X-Forwarded-Encrypted: i=1; AL+hErGEtCWOsCjL4TqeeJMTcP28mO7hIt6edB2Zol6Siv5KUuZvzHxnOaVgMXif8YG7TOCL8tAIC1wJ4RS6maw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y7O6ZzQV0kZ3ghuymwIq+vK5g/8PDu2ScRk6sWKM78FNeUoYQ
	42Fy79i1ixo/powW1fmUUtcvHNG8whbMmU5XkxWZFn0v65htCyLKZsWU
X-Gm-Gg: AZFdTZeYDwXtQYmTaW9BWPgrX7vGg+NKW5M6ZmSmNRLqmeJQgI2veoqtkzWrQKlmwPG
	noJ1P0MmZlSqYwOP6ThnU7dPKgzGJM71sSH571LqCxiQPUljPPMwa7GypO2QcItIeGuoH2cKUcZ
	HLQkzBr0XE5ontdZgVTp9DnFXJQ3ZmrKzLJx83/bXeQAqZdfxyk17QaqlmyJLeJYYFLajo/RYLV
	prZ1f7+/MRKdKCKx7pl9ictrkQnQNtIoYdBPxj8YH2ob7q8bIR7pGvs85LSP5TJStU2uJw8GSYy
	0pK6n5BBKeQHg6NwUAePOP0xUf2zH1Q5wgwLpXn9u2FF1J+0T7mTE2xv4/Joc+fpkeURYN0RXYi
	iKpCuS/UQzGZNOg7Lcua6xBuSpsFcedGItYCl3zk5pZxuQvUYTBPBYJQjTO00dY+oNP/Dq7oHF7
	bm37px8UCt4JI29XJa8AKWoe7G2+WDZ2IY568Z9CT5Fk4Fknf+KMx0rp96cIU92VDDlIOAylevH
	RLlWe+5i3ZBekVWOHqcqjRZ3u3pnO/tAPSF44IVAkmRrqJ9TFty3N0EZ1igGL5MhOX+LnBLzPJu
	OLu5MRntL+EnhVSn5kTxXWU8GfIhbWjt16VzvJqPwVclXvrBagf0xKOChaqNbxMpWm3Ur1WPwM7
	lMOAGmJPiE3c6koXvVfskesRjBbUDhBAwXYhHhh0Pc78EX936
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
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

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
