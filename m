Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026578;
	b=WEaFUOLWDj6EHJjW5BxYJJ1bsU3TNlqUmOVpPrQK074aUU3dBu7n76xixXVGwj5w9bVk
	 3iQqmnFpGHagfxA56n34OVjoI60o+5YbpZ89tMyyks34gVKIS94ZDQq1ekOk9ce4JlUuU
	 QbE7TSvDlAsE73G+V9CcWhMe2oWflE7QD36B7C/emACaWXJwWtCidBcE11u6ABo9tojV4
	 Ume5+kmCQSk6j6/Da2GhFipK7g550yliFH1rfYLmTLaimv5bZohS7+bEeM3f+QP/dJfm6
	 N+hSiXP9AyCU8ijU+7+XlyCgCyzlOQzng/lp5s0FqsIuaCgyEx2rFNA5dwfeb+g6q1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
	b=SHXSQEkG63jG2V9BgbvK0BwEQs+8Ktl2ShYWKCIm7nZPujMwhfj4mzPWrp1NMQfY+7eg
	 k0/zFwtCiitlDmF8rT/y3SrluqlsB5Oh1z6yX6fP0bQXVglOwmbWaeEIRwrF68bK1u6Fu
	 QJSAKsfFY32Bk48LUHmXSLyUWqNDf6GltulVJNNioMdcnew9Vlst15/WJiGHwHHBlBzaH
	 PmXBOXSuomgtDNiFGN5WiLQO8b8l2m8MYPRwAOj/EjITbCTUbK+3a3LxB2BYQk9JQ0eQ3
	 PEJksGp8yQlOAkUbUqGwU3rRN9N9KBhBqDmx3RImTtTjYK4BScRKF+FjGgOFCMv7Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58DB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1159256f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026576; x=1798631376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=Ebe5OjzMr8w/GQPyqOMteYB27Ii2i32ATA+07smSHMbCPQ7NRLKZbzi1SUOUJW1GAL
         unAZRl5DAmR6eCpCds5iB3CB7EdYmzmoVU9HY7G05ClEh9ybViZw+mshbqyoR+zepUbv
         EcIQgDp8PiAk2bfqA7Fu82nHbU+sta3J9nSXhh7nHdIHqyABwKQG1iAadKSPFezOsoGk
         lpKve9ILsr6/Vu6a6du2X9PsppnQIDZ5EgZaO5e9X69sngcvXjPjq9eIh0uGatO1h3ni
         moKOxjD17lUWNc+3gmdfAl+MUZcxaUb6AQpY1UbyW4FOB3+dzHpspz0UyawqK29iotTC
         D+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026576; x=1798631376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=v7rYwmUJ9/pfid7H1WaNLnEpttdMnfKmLGFPXYZSCSQ2owo0v/lCCfQ7dFznK11iDt
         gqPFlDME+wWaQo/QTpyYO4Cy5dc4U4xzrboEwef2RE8bBifd/e3KUgZNqluFJFGNVEmT
         8+X7jwBZjUTH9LLjXMGZsw1FsKFAygXwBS78qbq7JFrMq9IpShm1I42aZEkuMWHAaNiO
         pIIzDk0/+kx39Ej9ajXXVM1sT07PzeINr+HsCTX1vAhongIAi0SqG8U7GDTBECYDRM22
         ao4ofI5U10A/fAg4GHJB/x8c9nKLLl5IYDGaD7+KJIlWHBjyrYNYH+5B8aqkfGVzJ6bb
         IcQA==
X-Forwarded-Encrypted: i=1; AL+hErElES5owSek9vQ6SWXp3ODw9gEJ7zFKFcPCTKJdHLdy0oauAGF2CqsAY1yyHE0uuVrImUnYJLLP9pDDWMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj1uKHf5jHnG8K15pB2o/BGmgqud7hxeieeRp/sLisbP4rwtz4
	mbv9WIxN1wf1njUnxr/1vsEgtQKKiufWuLGjwVFf4d+MZxqCrZq5rTMg
X-Gm-Gg: AZFdTZc8cOkubfwxwFRQB8OmRJexSNF6sxOtJ6J3KFoDXaj8bxxw0ZMWFEvT5pDxU6e
	GX6rctLvFX2JKZGKlrCpZHNPT46dQh8qd5Gim2lSLCtVEEcUGNYi7Ilp1mbQpeuZbOOS7v3XsXw
	O0jgeJ1AHhd7/hUE34EJVkWp6Q5qv+0Ot8DGKhSG1zDc7MsXh3sqmOkhYbAMTNJ/EaMC0LzhIeb
	sEUOqYPY9ePrbCRhKk3lIzchzg0lw375QasHF4V5+TqoUIghwUt3cxDVg307J75d/2GMHgLPpeA
	R61Zd+gN4M4YZBzfwrrIaNKKziNZ1z6w2kdHQpjFyv/XKa11w2qEFNzCVCJqeSBLlCv1hqZPQzW
	MEYZTp2KhYg7WzG6MKp7KnstIXR0rgcYXe50vRusJ9Q9ryR9PcmkVVDqk53Q5cy56GFHEjQCsnW
	g7I6eSLCvID5HeHWcj6f1Lp4TeXVDd+DpqjeyXvj0lVYv+qVjlAEuydZQ3kHmLM9Hui7ryjWMdC
	GkJIW+XjiDAgRsUg4QYuXIgLGewPBTWwm9rMPJD0sjStCrqGU+xmKtI+TmbTCj0DgNEh3XROo4/
	3lHubjoIKGz90/k1Ju/VTMgNpznzWe356dFwUxP+okjo7VgUH/+v1EsmPhm4RlqvHnb4oDiXYNp
	xttByiii/IBpkO0GbCxI=
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4f00af241damr7288030f8f.10.1798026576380;
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm10881871f8f.13.2026.12.23.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:24 +0200
Message-ID: <cover.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The UCSI connector work and the delayed partner tasks can program the
Type-C switches, muxes and retimers. Both run on workqueues that are not
frozen, so when they are queued right before suspend they can run after
the I2C controller of such a device was suspended. Mingxuan Guo saw this
kind of access on SM8475 with an FSA4480 [1], and suggested freezable
workqueues.

- Patch 1 lets ucsi_unregister_port() finish while the workqueue is
  frozen.
- Patch 2 makes both workqueues freezable.

ucsi->work and ucsi->resume_work, and the work of the DisplayPort and
Thunderbolt altmode drivers, still run on workqueues that are not
frozen.

The series applies on top of the pmic_glink series [2], which holds back
the notifications that arrive during suspend.

Tested on OnePlus Pad 3 (SM8750, s2idle only) on a 7.4-rc6 based tree
with [2] and debug hooks that queue the work right before the devices are
suspended, 2x each:
- Connector work and partner tasks: without the series they run while
  the devices are being suspended, with it only after resume.
- Unregistering and registering the connectors at that point: without
  patch 1 (but with patch 2) it is stuck until the hook gives up after
  8 s, with it the unregister takes 12-19 ms.
- ucsi_suspend() and ucsi_resume() with connector work pending: before,
  later connector changes were ignored, now they are handled.
- Unplugging and plugging in the cable during suspend: the system woke
  up and the partner and the charger state were right.

I could not reproduce the I2C access itself; this device did not show it.
ucsi_glink does not call ucsi_suspend(), so that part only ran from the
debug hook and not on a system that uses ucsi_acpi. The runs with this
series were repeated with the code as posted; there the cable was plugged
in during suspend only once. The ones without it used an earlier version.

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Vladyslav Tymoshchuk (2):
  usb: typec: ucsi: Free the canceled partner tasks on unregister
  usb: typec: ucsi: Do not run connector work during system suspend

 drivers/usb/typec/ucsi/ucsi.c | 30 +++++++++++-------------------
 1 file changed, 11 insertions(+), 19 deletions(-)

-- 
2.43.0

