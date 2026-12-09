Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782697;
	b=v+3gruKV0IPwp87ftA7sLEwUQmDiGOteD0KpCYAlEz2Z3hSJCn9xah3lcOreevr+WAjU
	 Expftj+FzNFuSTNXjER/Pr5QXIkYCfDum4iAsSJmwrO+d1y6imnRPRybaBQD0Pg5DkKth
	 Mtdjhs9dU31XdK2I/KSggqZhdJpkjS5S4SpHmllUCwEzBSHidxREEvVFP0JXMu4k9KITx
	 QSjjdb1hRm0iNQvX3NSe0J/XB9Mc5XehUNg/xBDUjl7tGAJIG+0gKjBHjEq/qYIAv911i
	 rA913pvlcKyVJgS4G0oALCWYV3/pSLQxuhUOWfa78EHv/G/fr859fs/VWKNwnbpTeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
	b=lEnf/SQM1FA9uyIEwWp+7cRPP4Kxh4OBvHEQ8PcwNK0kZtZlNanv1ovEd11EVUJamTcW
	 lf0gjJUtx+vunDdNFZEQBe8fGKRtQIXzMTQ1N4lyHljJN+yo/I0Ckyyu1a5gmrOdYUIff
	 IauWNevNIT0LVpswOcX+LFeTsGBA+BlajYDKE8/w/TLmY/bG/fW/leiMSa44cu52JQyMk
	 G+jypYe4kQXza0KNS+zs/xcAvJ2aORFY0NhXfPAie7fSyLrXScQfBVwNZTfzXgSoiCGmM
	 l5/Mig4SsFDbgJVGczlWjAfWTuH1ma3sHGZvXQxoG1s+6nc3i3RQQrO/INqXc5g70ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3F2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R14Irw0V
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso528641eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782696; x=1797387496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=R14Irw0Vwa3a6VA6lNpgo1uzayiGvzxB3NRrz0yi5sABDZ6SeRxr9OYFtVhB/oaX+I
         vxDgwRTXr8X0dh+Rf440e+0Vziq2Aj0MIiIOIq4TVNZJNIVl/2sFrwBZkz1NAVOx5bO4
         EoNAGwP6+JBUXP0lmCNV2Qr6R8DUzKmh+ehLUFitGolQVE4BXHpuirSIo+i6zR7Q2d7A
         PHw/wy0v6qvyzA3+nB6pd0/9Kd8YGEjFGu/PxsAiFWW8uIvoKAonLbC0wcvkvxLDkI3W
         1dqZJruHIqJOyKZSj7U0magtVIspyDCztCBHPD8FGA+0LXg3I8dp8p0yOxsL9eCL9PA3
         JarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782696; x=1797387496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=effLxjJuiNO2MeNoyQbdUeBlOf7GfnCcpCTmJfTNPsU=;
        b=fYvsShWkVQ3quwesN5MEnjC23W1hfEna2KgwxjrIrWBRnpgSjHXRr+HEhL/OwB7QQy
         YAKoDLLBITzm9dQP8vgaWjbEBlXczgayiLV1U4lRJgXkLloqYEd71p2AWSVhaJutFdDz
         6zkhDFO7jinArcI6p8A/2cn0wvzwDfvsginObXmZ7r0gyqJQ9ueaeEp9lIbk3LlPZeEZ
         gjjKQwWyOlIgySIzcJkoxgfzE+Q/UMsA+GgioHQv0ZWIlswmsduC6aYRT64zEO7X7b2Y
         I683cf4QgGYwmiD90xn0gCglnCrYfJXNLrdoHb6f4lSg0b7xJ0+jMXUs5O6dEzLsqR67
         U5qA==
X-Forwarded-Encrypted: i=1; AL+hErGPoaF8kvUqQtaUV4ZDypbbga+LDJG9zYpeBkXLn2SjFL7nAPmYMNAPTQet5UvTDhOkWwzZlO9Ba+PIZq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuBYsDhHwfPTDyKp6n5EIEQWrkyEswE0UrCUoOb3hi/hCit9lH
	4LXGNGAsoF3SSbN3DJNCwB+DnQtaY+KIcc4OekScBfkLl8OJfRuEOxNG
X-Gm-Gg: AZFdTZc+U79zwVUdP2H4HalzTOlX71WTSZofsUdZZwNL0dXsLpUguuhLQ8lMCPubdBd
	8IXwcLf2JzF4ji6I3BkFBCQVb8sW8OryK1ynQIeOKo2m9LDbccQbTn/4PMZuAzBhfYHLmropKpo
	41U6Kj0eKtbxv1WjBA5aQJ9i75jDW33OlH5nYq5YdCp1Sid4dXlqjYPpII5YDafFZlS5AozNsW4
	gcL1Q56aNQSv1oyR2bYiEdchPhdxKGvNKzIwLracmBwtmaBMt82YWqFw1seN6cdKvnWyoNI3WCI
	D28YVDIbSU4rbYOkigogRmmf0i/C5HtxsgsA8bY7BDZkwWvPA5m5jej1YZGqSe+wBI46Whym6X+
	adRX4hmuOR86YM9S2tO3zI3bBQSUIAWR4PjiN75sWVRUCsiJQKN4r4CcPHBWyWdJ8IN88USMiir
	fsCZiAGZjivhZeCYnf5ol41ztYsMDauI09CE6pYn+jSKtBTeGQ1or+kMP6k1qCM5BTrITly3Kzb
	aTa2xEjVUprGou2HaJaYtLwrJrbi8hFTV45pP1uPYt6JRGN14mmA4tP85Umt7fpHoKPyNcu3UZE
	EZWOx4hgnbJARgogZg02MSwDkU/7FXI/gj55GUw7uS50
X-Received: by 2002:a05:7300:d0a3:b0:376:203e:7d7b with SMTP id 5a478bee46e88-389bc4229d6mr1155200eec.2.1796782695948;
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2616650eec.17.2026.12.08.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 23:18:12 -0300
Message-ID: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com> <20261209014542.1358377-2-ivanrwcm25@gmail.com>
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

Fixes: should be

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept the same order when moving to the new API.
8243edf44152 introduced it: ucsi_acpi_remove() unregisters the PPM,
which frees the instance, and only then removes the notify handler.
