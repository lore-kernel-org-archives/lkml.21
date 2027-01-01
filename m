Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780734;
	b=P0DeuYwKj8QTdEi3E7wbm39liS/FJlYSz5Sjx7VNmZRYCPkjjlxgikgtgg8v4pFQs+r2
	 ys6Su6bxiZkJ3HYb7bGNDK4ha2NHt5E2ZOigE92G29x6iIxEyYD2rTbC+7QGf0Ici3Wcs
	 keOvzj62lPSBtxxH6QGudBT3uIWNKYrjTjgO+CI6qiI3Q+doHeBKi+OIABgOrch552wus
	 GY3ew40VhgbEhzk3L9iO3a4uOQw3hXnJ5niIx2CVQ05wcr+LXdB+IAsQICTA/P99PX5KN
	 peOedXsP8CMcCfyHFVmD7Q9YDsLe6ec7e0VdnG+yXCf6ANIk7QxlOYDqU74623Bsj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
	b=sU0YM3CT5ALdZLyMEY2sr6E0DZIhy+r2BXosC82CrXCYvPc7lsQvDJW49u0TqNqwNudx
	 aba5TqJaZIIaFTHqUffGBdghjpvLnOZFtPupZLwfIs02x8pJhEdkux0d3rcT8jc7QuCZq
	 xg89aAYbt15rb42a+fNus02evf/HbNzO4pI+8gmEl6kA0A9e5+jiVRt9f6D+wQm8pbdVK
	 ACQHRFEDFHgocMFA/T2uqaKl0IB7iDOLQO2jbR43xQNpKMIvpMjYsH4cq+3pNHDkI9xvz
	 csTzZ205Ea153hdx3Qv6VHbt5YW1t1rlR7QZmiJ5RZdXXQdLHkp2lmt1km8bDhyA1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvh6kRGh;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5CF606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5CF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvh6kRGh
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so3091607eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780733; x=1799385533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
        b=Nvh6kRGhmrjzmhrsi0DjRK32D9bJlVw9S8wOownstf7Si12Hv5o9oxwl7E34GOvoCA
         6TuP/xllAJ7Ce/We22ip3ALJw6B3eComvhp/QNnMYZFrOce2WakKLa1Oi9hm/LmcdGfG
         fCD8MhFLiRFVv9ElAIo8KsDrtkY8TxjQsvqBZrgAZJIwmarcc3XyUwyA5jTF/W28nx65
         nTDgLbBjEXcm5OoWUFIUPF9HWU9QRbOfoWUUalq2zlNSCmkXpvSTWa7dAHWA4U8Po5IH
         LTpbO0B+I2SGlvdYPB1Yfqa6wbiZK83LVW2Jh0wo11/evh8Br6+tp+yy8HynZaBOQhF2
         PfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780733; x=1799385533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
        b=dOeMSGlNO0gcjPzJ73bgTwNfQKcfVCC/9fZQ/QwflxWZUMMxxTzgy2ehJTC7pkB1vE
         CkD4qDPQ+koLTNj39nP8olVRpyOOMMy4Htaxke60T0tj4s0RO3U0PTyFRVUp51ZoZPLe
         QsbBIYvqYpvHkAvi4hsPmFpJDK29ot7bdip1Bc0WsK80rvoiiuZO5LIDGFRN3ifZdl7u
         TNpxtC/csork9DaiueHY9qHAQAIpLsw5IeQDEoUbQE8ctKGgmXHUk3f8NoRR0XdjhGVI
         Mvckhz1LZtN6qvJgHE8TdF7HK2lIZAjhcLWWAK99t8G+sOMXEr/9mmjcBbkV6jUGuCrY
         expw==
X-Forwarded-Encrypted: i=1; AL+hErFAS0JhiHzsRRxpIjBnrJ79g1L4hLIPWfADl9Tg6PaX5CFPn9rN6PMhYhl++B8FZkYwmFFw3InwCwcEfF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/s102UnWxc+Rg0hxX6K0+QJJk195EXC7ePjJzrIttQTZqsAVM
	3S+3dq2Dw16K0oUL+cmN4LWXslDIJDeRWLringFZPOlpVXmX1p2l/XUQ
X-Gm-Gg: AZFdTZfJvz5dQlfUADsDULRYOjbUqQ4NbDj/9kbqxHz6hEGiA7F7L50F+9+h6bLTt8u
	ATbOOV82RvR1LOkF6SHZdxkefZ5FfTvdDctN7wqjZyAw1DbB1kgV7hcCmBTIlbMXd+Xi9NS1YuK
	q3L6UgINSi4bQbO5lmrlSoBqDK6uO6eB9VBmP/AlDMwAb9dP8I0Pox74ZFPVCqqXcUKAikq9mur
	86GvwRJBxgSE6SL2lBMm/EdK0DNOzMIW8879T1phzshD+tJThI24hKWy2LRg7qHdEVb1EH7ls8E
	s+am4PNknDV4iE37YSFyOvZ+y9azSUoSeC5IsjUCNRxNL3kp83w4ro9P5hzDIVTFdzAOFr+j+wj
	rq93qG2Y/khggfUu6ojOxw9EjmZbRPvmbdMFRNkAXf9wgW3QUJ+89eT8ipyg27BTqeEpKuPbHCS
	yf88XMaro6bgA6iH3HNP/2ggxfyqSRr9DfFI51zGHFoOTjDdwNy+spRcmb84hKssW/cUC2Tv4O7
	HVYfVb7WS4RvwpoFGLds6Y6/mk1fUdbLwnuq/krjqaprJqHG5re6UDRkM4rNZFg96kN997IjAPD
	1j67ZBWZGd2tIiJ1Cy20wb35DCGlyIA8XvXjc1poLUxjBt8qfhaMRPBw8V3yZv52N00iAf5Cew+
	lsfQ=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr47212622eec.26.1798780732616;
        Thu, 31 Dec 2026 21:18:52 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:18:52 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 0/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 10:48:35 +0530
Message-ID: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> locks dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by introducing and using async_schedule_domain_nocall(), which
fails to invoke the argument function synchronously, when it cannot
be scheduled for asynchronous execution.

Ankit Khushwaha (2):
  async: Introduce async_schedule_domain_nocall()
  firmware_loader: Fix recursive lock in dev_cache_fw_image()

 drivers/base/firmware_loader/main.c | 12 ++++++++----
 include/linux/async.h               |  2 ++
 kernel/async.c                      | 28 ++++++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 4 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
--
2.56.1

