Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950753;
	b=MTpenfv+QGx5MVKm7W8jqWVPWT7uRuut8JSE7T1JIR7bysfdvX9bGWmpXJGgDV5bREl+
	 x1ITOw+SD35FX4ysUqjvqp6G2g1HfZNWPgMMLud+1VcFkHeN/H2zdhux/wJrxBZBJCbA7
	 pNG/Vut9qDNBQ4Gx3TI+8rQfmiWUmw+2leJrSKIzzlHWHvlCj1/w8JIN2fhWQonZAlw72
	 XmRN3vD4i6piXcDxvDeRbrHZJ1FyyxXoHyw/EybDkr6NgRidPAVN/b2GdO8jzbhnhoLMo
	 tmXThz6M0Z6pnnhTvZ9rH7+oltiol35vMdXrjL4PCUxhoxwZHnUzqlEp1UZlZnpbBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
	b=WPHUVP4TuKdYxC+GDqVw+780GSMjqklq/ppYlgVT2g/OA62qIPqiqCx16nreiOphfbSH
	 dqQUA4mVnqxFK4wBxAdOJlzTaC1J/EpGcq/d/CgLwgY/uK8vAexnLh4VGR/3BnL2e+H4O
	 BcHD85FtLvxF/Rh1zCsF89UkdNptX+A/3UR5YgMMh0Ie/PEACKUoeW9t4LzkoqzhE1lSq
	 MlvFtXhnhQ5+b9WSUTcQrmKiWHpV6I+Ly6YoXHD7sAIIhJiEIMDzwt+UiG8POhb7Ys8hn
	 Lt8RMrNrs+HoXqJY7hLQOh0fchaWkRrk7k7ypck6o9kMYasYDdhnM+Nx9e65Uyv4Gxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIc8g8uA;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AD5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIc8g8uA
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso76095c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950752; x=1797555552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
        b=MIc8g8uAmHMGnQ2Qmojw6pdwOkiKytbLQG8S3Ny7TNIEG+Yl5M6rCw031xWzMeZKvQ
         /fdfX9lnaPxqdCeFKEd2RKrQsngvCC5cxvaZwP4J8JOPJ8CaSTTRyFNzupnvgqoNH+kL
         u2Md0BDZObBigI+UomgQ4Qxx0ROF4Dhup1DsYBMaVB9d1+oNgU7DY1oyoPFlrWWr1c6u
         y/BFOO9JRqb8Z6ctXqr9s/pvhkP5yeAJOAZvUpHtX89o7UAqTUJDurRyVxBCFXXf4AeR
         sD/n/cS1QdVq2eIJgkVb2oxmxHZsWXduT6uZk09/V9TltkCZehtuINF8VKejeGhDmjNc
         eJ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950752; x=1797555552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
        b=V/AqG+sUMXSVf3WOPbKtURRJkeN8dYdy06QexmqHXqM5jKJkV4kBRMGoD4mhNV/X+U
         krnM+XsVllqtaKapeW34B2O5uWbfhVQnBgKXQUybgsdHQU0Dr24q7rwOv72M08HHZCM0
         Eky+QKte75y/mP4NT3ISYT4H3b2CRFYyFmBw24U5ZW2P+1Ue5rXJ1MDfdTP9A2m7Nrjh
         TKuD4hD7amLTvcMttPUKOIVkxgD3p8IsXNSeM7XqyiWmgBP6Y+LAYHkoN1vLz+jCDT0P
         6itPYXZeuieqBPy+0TUIkggQXPxezZ5akrTCvfobpGIl73wsFANXfIKj5u+DxWdJT4hf
         3IPA==
X-Forwarded-Encrypted: i=1; AL+hErH8++4IhEtDDDUyYbcHCzeNxett66+G1D+Tj5hHgl24WVGmRGa8O3TNpFX9rhlrylOciUQqM00jDJDROmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oF23t5zv4pzvtPOVDqDzyUY6nd341qJ1r2aRZHP++qnSkUynC
	n/7kYNPuzd3HSRGrnsISOkSdk5hkWThCMuRmipZorIzUdcgzt6ba3zJi
X-Gm-Gg: AZFdTZcU7IVYSV+9JsNPKuHd7hOkul6sVQtT6k6MUlUHtMg4UGiadteJaGSl+HeZqlN
	j1NgtQNkTISsP0u/IhskxEwR+URaidpO9/DFlyCDhM8ToTWBL6jAkqBg8OeqMUISwojfsRz1QI1
	g13XQZUWrEOp3Frwr9ZInDZYz6d+RDnQp/PuYI2drCOETZkxsi+YaHuZRcVAlR8QEZ/EMoPskpG
	QKrtTY9BujoMJtzsn0a+jF8YDXV0AQ3WBrGEdRSLPMoBXNC+kVGinqL8UJeE6D9WsJnFgS6pX64
	7xlOGhpVbAWloZjdCK6cuzOVJlgDzAF/oymlN4tJ+8r0UHXKldIYVYF4EwW6ER3AXbBnHlopRTm
	ZkFtUtlB/K5eM4Dat6jEFU47uOhzzjscumrdg8ncHgoWEW3xqdgmqODTDmoXeXlnH3ZagHRgs/M
	9Z3jeBHtR/AhHvcKvgoTb+iDA0ioVwz9y/WvJsa3Eo2PjLH+kWPXHy86eIeKNQ/YoVE/nREe02+
	Rj93wx27eGpvBJQ+LZeBsAkJ7807q6TQdhudfJA5ETnQG00u876wDFuupA3KTBzXRcE8S8MsAf9
	ND7KoLKr19XUPfzj42DaB8y4BhlZSIjZdU+y9sgSkMJ2FXBhF0Urz6fIQV9IJL87ZMGbFDCkwRG
	TIOQHIJJrSWrvi6TDaKY4bBuJ0Xq/1ZjBhzE2ND7LMjSK2fDEd1w=
X-Received: by 2002:a05:7022:294:10b0:1b5:5d4c:d28c with SMTP id a92af1059eb24-1b618d03481mr36290c88.18.1796950752168;
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:11 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org
Subject: [PATCH 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED fixes
Date: Thu, 10 Dec 2026 16:59:02 -0800
Message-ID: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The driver configures the gamepad by querying the MCU after probe and then
registers the configuration attributes and the multicolor LED. Several paths
around that setup and around power management leave the device half configured
or still reachable after teardown, and the brightness callback can be reached
from a context that must not sleep. This series closes those gaps and corrects
the reply handling that costs a needless timeout. All six patches are fixes,
each with a Fixes tag and a Cc stable line.

  - Patch 1: Stop and close the device when the configuration probe fails.
  - Patch 2: Mark a reply as stray only when the wait expired or was interrupted.
  - Patch 3: Cancel the setup work on suspend rather than disable it, so it can
    be queued again.
  - Patch 4: Queue the setup work again on a resume that leaves the interface
    unreset.
  - Patch 5: Register the RGB LED callback as a blocking brightness op and close
    its gate before the transport is stopped.
  - Patch 6: Retry the MCU queries when setup fails, with a delay that grows on
    each attempt.

Derek J. Clark (6):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Retry the device query when setup fails

 drivers/hid/hid-lenovo-go-s.c | 158 +++++++++++++++++++++++-----------
 1 file changed, 110 insertions(+), 48 deletions(-)

-- 
2.56.1

