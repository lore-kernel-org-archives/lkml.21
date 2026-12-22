Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983199;
	b=1QkxfAxLXiZ0oNOCazDGrIt2XC6hMW2V0aX5alIdd2X+6Mul/SHTwpZwV2Wirw4FMs7D
	 PbQBtqg2Q1LUN7sirnKZEVsul7Icac8Rg+Jf7x9KMp+dNPK1CSgHiiIuhmq3qmKXUsF1X
	 UulzY0qEljTOdOVQr4kyv+MdNbqHmItQRh5Gsw54FZPSF/RTxC01KiWemo7sNEONFLWEK
	 QEQhEidfyre1EOPK37o/BBbuwPPMDlxdGnjgYLmKkN/LMZSjcdxp+S/gB3i517Gyaw4Jk
	 7lT3+F2nHeokDo6kOfiJFvl+dtd1bhzsuA2pG/z72wgF8m5ebHG9GdOqEV9GfZFZndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
	b=Y8umegxIxDibtWLEW9ppikYnIWGbMIhw8HprmdsjxR3YUz/BwBUcGMd0bw5cfrH0e8SX
	 V5HGmnbAM92r69xzqR6+WgstDeO8pWFiSPaqlVXcEHuxgwijDRAmJsLNuzSO8nFP3NpE8
	 EwFBQVPB8zuTeSM+uefRSTQNZCvazJHkoaPL2dxbTQQmPMEdMX6iCZh131ux6rQ7aZFmF
	 YqAHpLCYFta3pBfY0YhFmU7kG9Gc7926eMVveWU1EOQC6fReFBI1nKywx0Rl2s5D+aEkm
	 6WFg6kMGT7/neL0Zn7A3b8H6u7BaLBiVfJnEcM+AzqfCLP8JKFJ1fW86N19kR/4C44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DICU5/z9";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029F6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DICU5/z9
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1225796c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983198; x=1798587998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=DICU5/z9ZelJgsQDZ/8W3OwKS1tOLZKUVxruxXkDflT6//D6OpkJgiKWRB+MiBIWEJ
         d36wToOzPD2+A+NFm7Hu99JFxdr6VnyizTgssTju+N89QvA7s3fs951uIYCHdBgeyotQ
         ScbKG31CJUct5Z00c4mJGX8BTAnfxvf9OcS/awflJbJFR5GWpYA5UlNOYbIwcwuFyBrj
         gAY+/9o/G//vGbVGTQY7EAAU8Gf0LbF7Br+L4123ZS61j+BNZIREr/06LUIaE/R88bK+
         k1NZMvM/3cSeOdwY7rmjBh6lcqevVG/sDniSKjyQhYL7fOsfZqtjhW7HmHlA68l8hO7S
         7qPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983198; x=1798587998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GVIczIryp+o4b2JRyj3uJqqv/swWri6qwuDZ2QgW6KU=;
        b=0GyIMcwGbYRcuwYO1etF9OB65OAMXsMs4ofk+n5VzwGJfwhTZdwxYzDc3OJzhJqcB9
         Hm14tLamdmGDZFKSKrY3KzN4oxxIdUh6HRjaKux1zoT5axUrmnED59AJ50nxO8aTAJ6S
         gL8tQLir9VTs5D4tssVTinJ7YqBo8tu1wa2C4J5kgeNKfF7/APm7kTSR97hJm0/5MO4V
         J+9FQ+NJO5d43RNghuT4mepxvTveS7ydXMNEM+d6qMpZESrLShJgKXsG0+j6MWTmwz9C
         mcvipvbjZjQq3d8NjKjxJ2xswhueWwPt/sDC3VoSUI8wNUoV5YuN4NTBl7oKOF4ynC2O
         IPuw==
X-Forwarded-Encrypted: i=1; AL+hErF30jfdI25nMxO0Rz1DO6K93yFzgR43yhaiKwTwwWC+dJGjNekfIrf/o+VBrf9J2eWEFAvrQ4zpmFaEXlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoLaneNvmmFqdvC/8jrppiyALBshFNieabc2Rhnm5/c5/C402s
	vZPYQkzEqp6SkC3e6Wgu4RzdD3+J0j1yxIS1bKtzZkBq2v0zXCDgiIHgUThTvGpQTZw=
X-Gm-Gg: AZFdTZfA8WPx6N7OKtk6zuRbHNiHzGkw31IwpNlVGxB3aiUT0y3UDGVO7+YIAmolWkt
	Ksa8diF2fzSPYLVPNNPjdlqNICzUQKeEFOTXDcOATq7MI9TLVU2S0bxpH4zMPB+uwJImiJgQ8h0
	/iN6v6m/rGawQz4LroOODRLa4zcmFnGJj7PjjPEEQkA+h57it9JZhsRgVk2SDTxjhE6aBd0DHsd
	v9JH7ZihIBNS0rfPUjs6w3wBRXTPigbwgyfC5ENfz8HLMxcAs8ArTSxyUQUWulZAYaVV/ThvpN6
	47YXRnO5wfN54uTpoko3iIipV1F5xbCUUF4O4rQMp9So0wNeaD3bSB6EGPzV6Ch6oQMwMbH+k1v
	AyRXzXDXJzgCyxmvB56AB4mBDJmp2/6p3ZNfHVM8p4+wR0Nghu8kast6IMD6HKm+Gn06uv4ip69
	Eytnje6WbxZQKQjzDSV35nVnG8xqbKxQ9+Vfa9rqFN/+vCLiB4UpfSDQ/6nZC5pg0aL/hpq9w9U
	Wtf0rY/UVmFnqNSvHyuMTuAJMn8PE/991NG84QKCJDibf13cqkIqQYZaeQkTjmo+6Ldn273AwvK
	13/3NSGBH25CUFvA7xh2na2ETu154kAIzTasjNgPKVDluFXnKvxD6NDE/yzVek8Vz9WfSu6BjJX
	dUOK++JchD4xZpE5xoGM=
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id a92af1059eb24-1c9bb0c0c2fmr3316718c88.10.1797983198108;
        Tue, 22 Dec 2026 15:46:38 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm36364257c88.1.2026.12.22.15.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:37 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: ALL_TG_PT error path and sense fixes
Date: Tue, 22 Dec 2026 20:44:53 -0300
Message-ID: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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
Content-Transfer-Encoding: 8bit

Three more fixes on top of the registration series sent earlier
today [1].

1/3 and 2/3 fix leaks on ALL_TG_PT error paths. When allocating or
linking a per-port registration fails, the main registration's pr_kref
(1/3), or the per-port registrations already allocated (2/3), are not
released. Removing the mapped LUN afterwards then hangs in
core_disable_device_list_for_node(). Reproduced on 6.12.113 by forcing
the failures in a debug build, with a second TPG so that ALL_TG_PT
creates a per-port registration; with the patches every mapped LUN
removes and the modules unload.

3/3 sends TCM_INCORRECT_AMOUNT_OF_DATA and TCM_SNACK_REJECTED to their
existing sense_detail_table[] entries instead of INVALID COMMAND
OPERATION CODE. It only routes them; the sense data in the table is
unchanged. The rd case was tested with a forced error, the SNACK case
is untested (no QLogic target here).

The 1/3 message of [1] calls the table sense_info_table[]; its name is
sense_detail_table[].

[1] https://lore.kernel.org/all/587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com/

Ciro Iriarte (3):
  scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
  scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT
    failure
  scsi: target: core: Report INCORRECT AMOUNT OF DATA and SNACK REJECTED
    sense

 drivers/target/target_core_pr.c        | 13 +++++++++++++
 drivers/target/target_core_transport.c |  2 ++
 2 files changed, 15 insertions(+)

-- 
2.55.0

