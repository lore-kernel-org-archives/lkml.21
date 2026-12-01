Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116129;
	b=zGd0LEpxZaxTorJ38A0x3vRPEm2YpJJSurHE2+a4nM2OKK0tU/TxvSpa8RvPvQdoNQCR
	 n6njRMXv5vIkA7RUFXflq4dZz+UPh4y5OfK6dSjn+t9nWk4q9A5HHY7h9QAj8311jJznl
	 zWUQ1LnTbbXgJ5Pn8yoQRI+Tx0qMBY+qvUqtQwmQznK55FRLEVQB/tjbYVWY2eIv87YrP
	 Q6ocVhCX20moqAluzQI6DsX2NmuQ0CZU0la+95kws2qZNahPAiz94TttqWvtvnzriRSUN
	 EhjTHK0CzOoK5x6G1gU4jezQSlOaQXTk5ZAUvtxd4yOw1spjQjmwIjjEk/fCB7fKzkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116129;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=;
	b=1o0uVtMJCEgQSmm4AfDLrO441MVZI/7T8aBP9j5s5Hovea6Y+qtDU0y66cj+mbxg7Hpx
	 x96KIAY+rXIfXD//xHCg1hMSnXXlMSzzdO8jpyl0pd0STUzDBOD6tb8b8s0dS/JhsA7Ub
	 pR3qrBhgnlHbsreS9+XKaHIfkT36OYwIu+pBEYQduSqhaPCBd5xVyNMDmy9gQNGIOidYK
	 CTCpWqms+4jHuSN5YG+jNQeod3rGW/H1TXqoDaDTTyEI58rLXeYpT+2RjnhaOALuap9Dn
	 4ilO3U5dd5tbAu25CWYl+O0zp5yn+MXAvLMOl8SjYUfjmcxxnWgxk34QrY/yjOQmENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C0F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1592567f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:08:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116127; x=1796720927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=;
        b=fzrvYBCA26CiOAOVvbNbiv6a21UdQxWNo0ydOP9fEqOBkN5F7fzF9Q7DaVHQ4qqNfD
         jcqBiI+KB9BznEcET5YCjOlBG/7P2uRfhbIN/ZVX3pAeJ4JInafoKyYKXO/89U8YdUSO
         vI1pPN/a62eo7tIAUb87QAAR4g4BXNDXvUoASZ80Yq/SZsTTqf9p3Xo3kKaaQOHJZ/V4
         HlUuXXByFXnENCw427MxgqpRudK2KTfXMjVKmOkwMPlbbvNVR/uTYvS6okqArx5nURYe
         slzCf2HSpzQOhpiDuzEaCa1D/JEOaYDUzkzDU9GvVERgopCWubVfy5R4yoqf1EQKFvg1
         JzaQ==
X-Gm-Message-State: APuU4Z+DHVZgunH5j4SQjMhwc8Jjww0FSWoMsGwRwuW02db00RzjwBUr
	MB9CR/S5RdkudUxi4ioRPILApRgwrvzrNajnwbvkXzOk45IU1tINQiN1
X-Gm-Gg: AZFdTZc4SKZQneE99FqNGnSxKMK+CHr0GT6ZXiXvcA6+9yeIxMvTOtWm8SOAVLivS/J
	ITmdNBO7LL6hRyfxyA8A1CQ0mZqFhQRWqYzkVjAPVilK7J0w2xjvRcZ8/ydz5uhpQ4eLmPZilgO
	0P7vLWtEQ1xjTZlbxMXzPGzK05KNtAH135U/1pdRM/nLEbTEjnap4cu7lFfxusSSFEXkQRSf/cD
	GZzzHXZw3ZfD5V3P0cPXz07T2Wd8z8YWA5Q0wxbIwepfyfaUEWpry8DYJo7RtIXrFv07BE5kwuc
	s81/JqW1M4wMPur1yqWV2PmwnCqkmYYEtL19gabbZ82cNxzHjX1X4BYwxQVE0IE/iYei7pJ+8SX
	LkEnj1cu9yZ7WMKZKm4yXAig8cMbcCXZxri2R7X/jbxfiQpAl+IGMzzfHrRw4WlDs22x8EphCZJ
	lrE1JMVlzrZGJPxHYK0kK8qK2L7C5gjNWPWb8LFtnFJXQyvMUbCaVYBfXuvjr8+2r2LojtBzo+F
	bN8SmJRNaUQppgfZzqJLtffCcKydpqJfC0Kv/g6cwabzz2S7QQasQMTyzCJVDKmcZ8IKXeqySm8
	Td4W8OCv9A3P68PXfu97Qhv3gOXh2DsXuBu7oqX0kNQCpYPVqGs6aDAo+IC3BCizEmGUlWZ+Huc
	jfDHZ574iXWrLscJ5lQAxwMeBTtmpYkfK/ly6LtlTZgblKQ==
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr81075268f8f.24.1796116127015;
        Tue, 01 Dec 2026 01:08:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm79754364f8f.14.2026.12.01.01.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: cristian.marussi@arm.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	sudeep.holla@kernel.org,
	philip.radford@arm.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Tue,  1 Dec 2026 09:08:45 +0000
Message-ID: <20261201090845.126033-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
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

Hi Cristian,

Works on the Khadas VIM4 (Amlogic T7, firmware 'AMLOGIC:' version 0x0)
with next-20261130: the quirk is enabled, SD and eMMC probe again, and
the board boots.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
