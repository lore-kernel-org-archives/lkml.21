Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413171;
	b=1ZFeV2ZYvgUIRHJKUbtMDZsqCyxGNyZQOSZuzOFO48fuuPC4OppZ1MLFS9eayfqk2qoD
	 UCyT1Ce2BwLieoesztVjzx+UMTEYKX3hptwDSQv1CemKknfUmZQDzcL5tQWL8Ne8a45Td
	 Ev4tk1Jn+b3k6X6Yy4hB2OJdyzvHHgnbZy7xkuQ3pCb6iKFJq0XQiA3rr9vCrbdbvLCkA
	 U9Nww8CheJFsy8MHalt27qsgFjLQVFZVrgQy8QnhoF/JxduiDg3qV/DjuESJBaux1MpID
	 lYYLWBfQV/qQGMEUuhzPlC/mjjFEqyx5sqGeLf/lVRGm/vYyGxF+LtK+E6BFUkIV9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
	b=o4Q/Cy9uQOvPk6HFK8CzFqM0CaPVMl0oUM4yKsjUd8gLH7PYb4GBvGQKPkXiAiiAWmSR
	 s2iby8jujQdVNHDGikiVann7iSGB4UCR0VENbYrT3pBuziSyB/f9Yk8PqxrxB1Uq1YzAV
	 wZFEq4wO9DafR8zlyqfA51k/2BXGq35v8YYZG/9X++ok5dbR6MqK98mX7kf8aULLyTg1+
	 fT1Fm9oyxYdxjLI6xNosA7bmHy6cj3OYdddLTpKGdEV5R04mW6Os45LDVle3hN0InbxLc
	 NooXXWpWfU81uoeQcrkAZPe3XWmF6eroOFqLmKHao6YoepU4/bguUVpk3ElDPrOgmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SK4mr9x5;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256FD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SK4mr9x5
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so3655844eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797413170; x=1798017970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
        b=SK4mr9x5qCoKtSQYxj3QrssYg/PlhRkPD8qCdhnmINu96EvJK6ouDPUKdL94i2UL3r
         FkIYuZ6sv5nLDOWbAOggt1ACi8RlUYCLh0Kg4kvlwKnYo4ysrWQHYFk0ruRnWMNx3JPn
         1fRhSBDv2OEwpkQN0qAev+R8/VzATryY2op9f+byzhZodp5YnsFiI5J/IDTWvuL9JWr/
         rhiesl6OAyaPLLDhRjx63cHlAmxDxEGauRiLnZgmfWVY1MRMFn3AxIlEZ6haLWcDDLNm
         OKeIs0igzAjAEFxoGs+grbcHXqsfgrjrVVmKfNYA0HvBwTHj3JPdue+TKvAQ6mz0biDe
         UgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413170; x=1798017970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
        b=qf26EsivzAc47qabGO2jLVI6UaXYQ94dEj/t3tjoeeaJS0Q85mbwMAbtBjFAp+V83a
         iKCTYGpSV2N4QBDzHY8HpLEx6tLH8eAmlKH9xGevBYHkFJDiWzrx5MEEe5c4bGJf3Beu
         XfM3oIGb0GctxP9F7Vq4p2kfPkzwdwtmfVEAX/L/2zi5vSm+xTncRDK1Ihz+rBqbJmX0
         pf+X2LB34H9m4xZzAjImkwc9akypMLpt3tvJ7jgAWb7nSbXcXgwUoLvWfB8/yvm4Kzm7
         i0eTbHegJhA81Dmj03Ncm6Xh2HJYe0FtqMPM5ELomzWJ0YujrvQqe2fSdLOyJOuCYgGg
         9wKQ==
X-Forwarded-Encrypted: i=1; AL+hErH+dOsYR7HCo2GlqkrpFIK26rSdVp3An+lRQla5mCF8UhcoesA9hc5q/WOlKgf+JSpKNdl936yf5gDofsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCTCIUIVsWBNfjp3shG9q+fkyLwFH8cImsfweAbI9egldco772
	0qqudh4mOZHkwnnb/r6uT9ves4CIKA3YrkIpQ/BY2NbLVPhQEyzDptNydQ0l6LQll80=
X-Gm-Gg: AZFdTZcs/Jj6FlhGXPKT74cM83BuwkLIo3N2DnzlqjcDr70MKDsq+3sfksH9V7uEKyw
	vkrnE2DvtgmbIiGGdR94JTqOMZgZc20CsMlltC8hfvWOcBp/GVq7X8MhBefGCXuNuBiOgtGtnEG
	rSgg0IZ8/7hse0EgT69MlfqO7OKat+VDoQLeEe1rdkSlgWPw36rYmG1W4WVzi4aQJqzUKlOFDHT
	sEYo/DUELLy39jxk07NwONN5NosEtulxD26abaIrS/hgYkMsfAiPfuw4bXiDRMbp8wQQJzs70uu
	zaLsrXFA2uDW3H+80UybEH9sCaqCA2o7lM7MZ1yxRymzk0S0pLhRli6ctdo57zZgwlnn4CXTGZO
	Dn+Glp/TCQ5mzH1YKsiYoGACy+ekE0WhQNhT02dqrSSfODYYYmDeYWZxx2RG8YIKuLj2EnyeEU0
	jBkuqQSuFKsWYlNC+/pHkQ4129hyCCBBj/zEuudO3xkR9sB4vUpcclU+c6E1TgRjaihh+dLChIb
	gqMUH8sEzF2v6slquSsMP0E38aNXlkGtyb7CSJ1yxqN/rDQ7z0KDNF0mcEk8OM2tjmYwBm6Xn9L
	70mA4f50Pgx+yOrxJHhnC3e+yTh2MdCnH7vd5Nu2eSkYVf6ngRS3U4jrUrkGgwIssKK1MTWwjtB
	QBwenopwA/YoDtFtWo/zjRHF5nh9eK2DelFQc9ADySo4p1EydAaJgeO1pw/AvPv6yQTdefM52PQ
	cdS1HS9sEFouNj+AA=
X-Received: by 2002:a05:693c:2d8a:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38a57464adbmr2049285eec.2.1797413169764;
        Wed, 16 Dec 2026 01:26:09 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10497759eec.28.2026.12.16.01.26.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 01:26:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Wed, 16 Dec 2026 20:26:00 +1100
Message-ID: <20261216092600.76067-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215233933.51378-1-8@tle.id.au>
References: <20261215233933.51378-1-8@tle.id.au>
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

A new data point, which qualifies one statement in the commit message:

> Resetting the slot afterwards is not an alternative. With the GPU in the
> failed state, an EEH recovery of its slot completes, but the reset on
> init then fails with the SMU not responding at all.

That holds for a reset done after the failed probe. A reset done before
the next kernel's driver touches the GPU does recover it.

Tested on the same machine and card, stock 7.3.8, bare metal:

 - Normal reboot with amdgpu bound, so PrepareMp1ForUnload is sent.
 - Next boot with rd.driver.blacklist=amdgpu modprobe.blacklist=amdgpu.
   The GPU still has the previous kernel's state (command register 0544,
   BAR 0 at 8GB), so nothing has reset it.
 - Reset the bus below the card's downstream port:
     echo 1 > /sys/bus/pci/devices/0000:02:00.0/reset_subordinate
 - modprobe amdgpu:

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

(0544 here is only the PCI core restoring the saved config space after
the reset.) The driver posts the card and does not attempt a MODE1
reset. The same sequence without the bus reset gives the failure in the
commit message: I reproduced that again earlier the same evening.

So the difference from my earlier EEH test is the order: there the driver
had already tried MODE1 and PSP resets on the unloaded SMU before the
slot was reset.

I first noticed this with the card passed through to a KVM guest with
vfio-pci, where a guest reboot works because VFIO resets the bus between
the two kernels.

This suggests a second way to fix it: have the platform reset the GPU
before the next kernel probes it, at shutdown or early in boot on
PowerNV, and leave amdgpu_pci_shutdown() alone. I have only done the
reset by hand, as above.

I can pursue either. Skipping the unload is small and contained in the
driver. A platform reset would not depend on the SMU version, and would
cover kexec too. I would be grateful for a steer on which you prefer
before I send a v3. If it is this patch, v3 will leave the unload in
place for only MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2 and 14.0.3, as the
Sashiko review of v2 asked.
