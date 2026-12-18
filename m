Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613669;
	b=ro5/DMGvBX4rjDpb5aQwR5ldQdyVyx2mqwzvc2kdbEfldX5tvVr6+ruJVaC7r8+HrubS
	 pe3FzKeO2ZZKvEmq6PSpPCQDwK2qclLgb+khas+6gmalqMCs0Tj28DM6eO0oBF9YzyFas
	 67P23dxg/5mrXBaA1eodNGa5TAcPr87EcEiUgZ5HY7BkOpqXZ8G0JVlGYmpeglullFM6+
	 MzbGLvVVbh24bHRC3f42NCN1NdINj0fpyDXDDPxO1feCb+sZCnkLYwpDOQRhB8fKibIxw
	 ogGcSI0iZh5gtIKlEtZRg3yr7xwtsOKsVtlCngi8HdTtxOiAJ+nhs9j0QOi4D7QgvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
	b=2IU4m0c1sK7X+ge1p91cVzOvbow2mKyhQohLFKaZeZ3OQTMURARt7jdijGo9rKHsCaMU
	 yIoozRRmUO3VekpbSd77oIW32QT4cZy8340tcqTLemGg9PQVg5whwmbd3WFMguCAPDDGu
	 lmmdPkaUKS4G6ourJBinG9Mnze23nrQiw48BhSTI77n/urW5OdBiVynyZ0qs+bAe3uUps
	 4ipxUIGM5ZPaEah5ebowsawFr5b41OIvaj5TMegt1Rz4r74lH7mxTz7ZwEUszaX6gdLsC
	 qlojZ6061sCMUTaskVNUc40W9bSgN5FpQgMDYq21nXP1NHs+iPDqz6B0hAPpyC68zpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3JOLtMI;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376A7606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3JOLtMI
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc758830601so1653393a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613667; x=1798218467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
        b=X3JOLtMIe9+V7MG3S4Mdup3zD9gynds2lAp/mB/+4MCwuwizVUHiWHG1bz7kBLl7zv
         ciLOp5B5sgSNalZJxA7/oi9Dci6MTixyNfaC/emGgpwmrShNx0LmtB2neUd1zWMJdlch
         0sV+D3mGxikdGxL2yEDceguUj8Ubhp9RXU1sv+YFPn/CHFqVlDI07Ej2ZcZZUmZSkpcG
         QP0tMgu3jmnjA79QJYNPMKI5jQhC7b/d5Zg/p7QEhh6kmAEQFA71zIRxvZ3XLE51k4Of
         RXzAI4uFxKEyWBvwTPkjaxES1seGSLM6oTjVKZo08Z55OE5aZVaenq6+kx0teUaADdm8
         bPUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613667; x=1798218467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1U0DwlynFWv9EGb06UBsgn0d0jqclfoStloKb6ZJy0=;
        b=Oll8mq6TQj5Lk59aKYktHWSXGFDFv95Iu7o2SmATlzt2KpJW52wgdm59egHRi9xPLX
         9PXc+SG5BkX53LEbILhv8BttvwVyRSActeloNQSo3G5b1nqnEPDEeCH7es9/nns94edz
         mXlSPeVhZyJWyP8f1u69Bf0hnhgtvxEYs0TuVQG4osjqE02EJ87qDs0c1ghX7i/GkVaV
         Eq9uyP2ZBrvtpjtTs9IyExa/kEzhnz+ifiEy4LoiTYrUipTRSe0j5aWVRguob0rijFO2
         /Z28CzwNOMqSZHecyJKd3Z45qfZl8udum3r806fRK9DTb3n/yaLjolma6obO4l6znHJn
         RbAA==
X-Forwarded-Encrypted: i=1; AL+hErEE1CniUdd578VU0XSA4OqegAcdFhb0gQrtVdu6QMtwIo2+h98c8e+vK30JqfF0Mw15rrojO+5h5dmAUBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uERZJw5PNA2NaRQZgGHI7S+/+qheuIcvHPwHGUH75rA76/Rwhlj
	/xwccmtROin+5l0WIjfmdG7JSTzW3u9Oni0Y7Sbj9nO21rd8OUIMyeVa
X-Gm-Gg: AZFdTZc+Q74yQdiAKcdm2NBWbK3w+k//IWBOrm1fmUjnIXhiNKCMmWd7NTUf2GXZuAu
	LzxQkumfOmK7CynM0ur3Ny6P3G7T6Sq0AQ0KTqDGQlLyzs2jHN3y3NYHs0D/L+FoIftOU4Md8Mj
	/hb0pc+kPyKIuyoatgSna0vkZlyh5iTfPtvr7ufiVjiNp3B6ZODy4ahj3wdfzQmc8PvVGJAmqn/
	/TlxDeuCc1LwFDwHw8btQPUJpzHN1Lw12PZiiq9N7Z/c33jwHaERpSbmCLykFxGA+t8sJML4xfW
	3xx5A0FryPUwZnT6xo3wrkUXhjaLkIJpLwtJgV4ncrK+PZr4qfavFtP7XmwoIF2K3pvZQ40MpyY
	8kqJzBqjtESeCmqY7TGKLHWlNseeTyXofNtO0fzQV2a13AtDoosuqXcJWqrcpIQr6XzhA+xm9pl
	LBujmCgQ/M4lTsFjMNJ/3+87xwNSOmVX6RkLyWGZEG+JJxnZggdYszKrPNp+xwDgk4r+HQq9GQh
	1wwgMimknIrK7akO4g2m5s0jzSFeAl1xir3qP8MY1M4AG4QDouGP5KAV0NEjwMxo8k0AOgYYq+8
	MJ+Z29E6lnsApOoRJhr3J4QtZ0qQCu91Nxmj5aziCwCNxEHijTbc2wo7Zg+F3hpB4/1kAuVbNtX
	t4hkfVP2cWtWvBjndT9/tSJqii//7fk+0gg==
X-Received: by 2002:a17:90b:4fd0:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3b970259f56mr4911949a91.43.1797613667428;
        Fri, 18 Dec 2026 09:07:47 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:47 -0800 (PST)
From: Tommy Hsu <toy26zq@gmail.com>
To: linux-media@vger.kernel.org
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Tommy Hsu <toy26zq@gmail.com>
Subject: [PATCH 0/2] media: synopsys: dw-mipi-csi2rx: Fix stream handling with routing
Date: Sat, 19 Dec 2026 01:07:38 +0800
Message-ID: <20261218170740.14325-1-toy26zq@gmail.com>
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
Content-Transfer-Encoding: 8bit

This series fixes two bugs in the way dw-mipi-csi2rx handles streams
when the routing is not the default identity routing.

Patch 1 makes enum_mbus_code on the source pad use the requested stream.
At the moment it always reads sink stream 0, so it can return the wrong
code, or dereference NULL if the routing has no sink stream 0.

Patch 2 makes enable_streams and disable_streams translate the source
pad stream mask to sink pad streams before they call the remote
subdevice. At the moment they translate in the wrong direction.

Testing: both patches are compile-tested only, with W=1 and sparse on x86_64.
I have no hardware with this receiver
(the mainline i.MX95 device tree has no camera nodes), so I could not
write a reproducer or run v4l2-compliance.

AI assistance: the bugs were found by an AI assistant (Claude, by
Anthropic) that I asked to review this driver for bugs. It also wrote
the fixes and the commit messages. I reviewed both patches and built
and checked them myself.

The series is based on the media-committers next branch.

Tommy Hsu (2):
  media: synopsys: dw-mipi-csi2rx: Honour the stream in enum_mbus_code
  media: synopsys: dw-mipi-csi2rx: Translate source streams to sink
    streams

 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.53.0

