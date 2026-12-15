Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336045;
	b=qCtBMEq/WbvGhlKK9nDhdqfSEk9BZ2+KhQHPwhn//s4fdQahHDh2AYTNmisWhhF6X1WN
	 eV7WcCi/iyC3tegwaP1EaRmnEX8gZymDVBhjaeN3ughF5kejetlP+MMKKSMadv9Mvsoqd
	 uJ3N0aF6oDPUSEYqzeocHiRQOxaAW2xW5aSY6kJJR0G/iKc1WnnameQsJxe5LQMUwJlxx
	 r5t7O/DBCzF1ApxH/RwbiUb5yZk6WRkul1VBVZL0WO9Vy1qei+OGQMsk+aD0+fhtSXJ9x
	 r+ziyHYMXZFJVVOpL+9Y6otU5sXJe3JdzltAQ3Mqi9MnbHmuQd4CZH/Ml0CXiAn49Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
	b=nIapHhdbiWUl78HyHb6AF/ScY2HMpvL2psjoF/5SMtYcRqBJPnk6+TaWQlqzQucPWMdO
	 cUAzwjAG1XzcQfs0EIEHvNRLbLvilhGufToasHiVH2WpLHpzlQICR4FhTrGNMwQ+U+kNZ
	 /MymW4t5uc6xrNoUQwOJ0Zk7QaRDg1ZZmFDMGs74RHww7CzDDPMjtqDb1nidhV6QqUUL3
	 oNj3miYMRqcOknI75r94Ts/U1LJHM1nqPywIc0Kxj2/0nGDBZbTIL5kdnpgECRCtI6WSC
	 BK0Pmja407sipfiLkWouGF9WS5lhZoUKuHevnJrhxA/e4mJPApWwNVMGsclF9k7/GLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eflxMoS4;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D15606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eflxMoS4
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso6518225e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797336044; x=1797940844; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=eflxMoS4bUgl7C0wJju+jH+dqmC8JjcV7J5irB4V5aH6XUkxxgkt+XhgEa/A5uMIX6
         uS6kk4vxpGIDraEzSAMZG8SDeMIu+asYEWcNEwThGVfrgycZLvka2bQoiOuuOtQcDOo5
         4T25XMrCFSaioITA5NEQmtVu3x1KFLOckF5JZgM9Wx/wifEcpPa0FAs3S2LvBxzhZhuY
         gOuT9ZeaZF9q5gcI9jvw9/KWnHTCpL+6IMK9hVnmdEhzaf4dc5G/6R2KrV8peh6NxgiU
         ZJyvIYQMux1la0w4LZd2WC9wJkvQ/LoPLZRcZgXYmL4b9N1IiTp+CXgRdtLvWlK/TmiA
         MtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336044; x=1797940844;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=rcl818ywkOxLqPUu9V/BjXZFgF0QdlYg8qIckOqPWkC1XMO396tu2b8cVRUjsbH8bU
         Mi522r1amXxoAGpsgm/JZUKxSndA11fcVyiscAbnOAzIaGDZzL+yxQKStGQU3Xg6JJFp
         R3adzXlwYq5nSj9BUmdE6ASJjeUsPB362lkXjzrSsUgaJZQM1V4VNpoH/IKUZF8nZaKk
         oFCxpFE551J71r1dAdbO8m0R5RjjZh3zXBebjEej6kKyLt/T/PPdjz7R7YXr49swthCk
         kiZn9T+rW3HEZvCSj8WD3QsiXEpycoYDQexMbZstM9F9F+LJE1MjEuSh6WeBULcwNkiz
         d4yg==
X-Forwarded-Encrypted: i=1; AL+hErHBW1h7bkM7RWaVlWM/EoF42tjjfiu4zWtW1F7hwjM7mkepdOBDhrOvzCLebManMgKg7/f2L/NJp0oEUPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUOJIuCv31sUxN5hv0nH1ayJ1VvCpH/2AKwdXUYm0VkXM1BToQ
	rFNkIDeaiIp22fRYPO4UWCh4833I4NfU9yuCbYVo84X/WNfP70MafC7F+Zl22Cg3bjZgbwpdcr8
	laVaCny9lW/Jb6joNMQ==
X-Received: from wmgp16.prod.google.com ([2002:a05:600c:2050:b0:4bc:1bca:b9c8])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b08:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bd8c507e26mr35597635e9.34.1797336042441;
 Tue, 15 Dec 2026 04:00:42 -0800 (PST)
Date: Tue, 15 Dec 2026 12:00:41 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215120041.2806444-1-aliceryhl@google.com>
Subject: Re: [PATCH v5 0/5] workqueue: OwnedQueue and ScopedWork
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

I sent another version of this to address bot feedback:
https://lore.kernel.org/r/20261215-rust-workqueue-v6-0-9143688862d7@google.com

Alice
