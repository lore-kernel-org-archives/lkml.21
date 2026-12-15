Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345155;
	b=qKpb0XlmBtCRYTuiyeL9lkXAThucI5JrucYp3yxGn7TUnBRPzO97FBBymHT9bFP1BLRM
	 yOseRxAdiOprcF8Rix5lFilOJC18vnyQyb7ilJzGrdCkzfXxgClj5Qbx87DKJMbAHbyug
	 EvwprtUlAZKirOa/6lxiGF7/7tdh/1UDl4F3NCv6eeoMAPX/UHEZoHaCGJ9K1YmYGKRZA
	 yBI/4XzOc8l7ZUOjSeQZOuahSmcbRC6Qpk7Vq1VUtNshdFGpGf8tFluiz4Xq8t99aKzM8
	 hApHk6S0CqFNTSY9dga81BYWamC3l45a3s5FQKNHYynUJ2F4DF539IAUDnV9hmg+lLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
	b=5O5dL2VQntWdHj5NzW7yFbyavcawzOnohQDfim6JrSm/7GQ9g1w7yuThLhGw6CSYOErz
	 o1IPbh8GDevLich38UtvFqkJ2ET9s1jDvjoHbT+sBpO2aCA7Ub2Nzby0fEITCcRzaYa/I
	 WndpsrPplBp9L4dGroxBAB/aiMTqMPJdUnsCy3SCH3PZMRLqEldvTBM020l2v/rD4ZTEP
	 hWhJ+EenIb14HvRwO3imePUQEayl8zDFRpA2gFOi02Cw5Dh1ugOvWCaDcaj8Qd2vXzGBI
	 awvPkbdwk5YG+fHZ48scMCnRneb37vuX45oWcbgsUbBQcU1AdZjOaFAzshUStlACtiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ij22WZ9E;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D97606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D97606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ij22WZ9E
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so6901335e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345153; x=1797949953; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
        b=ij22WZ9EPGf5uy/NIyNP7cPepkyewas7c2pjTkQ+At5pMyEED0O1ke8Legf+ApHEDl
         2/eMZgQtIIqCFBsabkTAocTnjcVtji9G7SSFumQY5VEo0JdpPXEcu6G7MlygY0JzmWAr
         Kk6wCozeFRby9baSmeTVGlzf1H4W7kXBtMV4CVlwIsQK3s9J5gDeTsZsUGf7VD6i4/bk
         0R3cQV6hZg2JpnL+yPmL4F5irB0ESx2Gu9rFQPqeaiMxrOzPCoCl7LY564QiZU/v4IgV
         VY23nnQBQe//boMjqep7H7wMumOmi7Kdr6z8FlPz95mZ1PSwGNxE5WwbrLDQ4/Q60kja
         UqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345153; x=1797949953;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
        b=tu4+olz0dgcYIozxcQp6hZeXEL1GFdEqfmypNf9SASeuGDmpux47g1dOkfHa1TQGSH
         5QhMIRzoAA1YJ2pBftFa03CR4FZIPrtLhFwSMOnXN9vxV1uXnNPdf3JaEi99aaviyII6
         4AscJMzuUrLzkkHuU7/3DZe4xlCWqrWPi3Uf4qP73EKmiYuZwFjuZ8j+uuSgM+0OnXi/
         wx+XzbFQsGL03B9qVcy7F5RHU1XIuW3Fqa2mJpSG5PF2NwcN6X5psNLDVjKdPNCVvi9W
         63iP5uwlM6jxzpEUumiaW1F+0J4IiRyPR7tw9Yqy/kD3Sf4qAcdrd6THhe9avLmJ9Ml3
         oA9Q==
X-Forwarded-Encrypted: i=1; AL+hErHo7scIehTUhxwCKpSDNdwXpkPWH6JMlTttCDuj5VxFzmNj6tg2tquLI1FK0xWOhjFAVUZMyXCvLyDSna4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7LU4/lMzlLg8A3Ob5Sop4Pp1tU7MjPYA7XHO2rSiIZoC++UZ8
	pAnIqvRL85PDJKrVeAmeT+DX/FlpNBGOvs8Vg9X5R4aFtj/OxPAhF2uRw5lDZXbz4FUYEkVQEYa
	w/mSKuV0zPvMtKryaPQ==
X-Received: from wmsz2.prod.google.com ([2002:a05:600c:c162:b0:4bc:29a6:a929])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:524e:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd8ecf5692mr31183685e9.24.1797345153273;
 Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:23 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAHhPIWsC/x3MQQqAIBBA0avIrBNSSK2rRIvUsYbAQkEC8e5Jy
 7f4v0LGRJhhYRUSFsp0xw4xMHDnHg/k5LtBjlIJKSZuKXpM/CoFHVdOmNloa4PT0JMnYaD3361 bax8FZk9zXgAAAA==
X-Change-Id: 20261215-binder-kvvec-6c18987bbfc7
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=885; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=M6eqoxSRHoyKBUnxLGvPRCg9721tor930eOJZZ6yOOg=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9+dJ2A37wFhClTSMyMNXuAWpuDBwIJjGfqJ
 dzkVmufNVCJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfgAKCRAEWL7uWMY5
 RskeEACcCob2KNJuNj4VSnHzDWUZcPqgkLqR6+REyVOQEBVzq2Fs5lbWEfO24D7t3WHJgqw3cXT
 DWtoXgkEtPNnyL13hpobuq7QaUvCtt9uwYo/tzvZzGmAu7D0+nSRXxLelCets8nSPS5UG9XHAzr
 Xu2ZQvTnRx9uIWOoY8BKLD/C125/qNNr76CNjZOL9itA4M0wBPS30cB/aNPBkgbeJvNnFTk7Wrq
 Cl8C06oS7GXnLAvdqzKqSnmLuYO8xRR5kSMOzqJDZcQclNuoOeeHcWk5UP/i3i39BcnDzC8YnYB
 6rllGVceuwRKe0Quc8jUQdP9EQcUNzGA1IMF+BmXJv1nWAbKb3IO8jfGRfRDjzoZcMVY05O7i06
 06zpFeuSD3z+2FWWIMUR7ZchnQQDL01TlVlM28jJl03dgetNThoCZOGxgv8Jte4v+JpqSfkLXZv
 ZjckLCxzbBTs7dXQJfcgCy0A3b/cEIpj/ibADHmN+gqyEXat4JsC10sqHOAIFnL7T1bj4KWbOCZ
 DezHp3wwwhzncYX6ZFCmFheQ0C1eH44ywtmsPQKBWlx01bDLDkx+yWQq6QkslJ00O0XOG4zoshg
 22r3lTCN9FscFoCO2lsbuVVBgI+OFQrC5fhvCMyECIFDuHoPLy5e/r5vjExwiXLH16+k2T/PsSC lQcaUAVj6QHDfSg==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
Subject: [PATCH 0/3] rust_binder: don't use kmalloc() for userspace-sized allocations
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

This series switches the remaining userspace-sized `KVec` allocations in
Rust Binder to `KVVec` so large allocations can fall back to vmalloc
instead of failing or triggering `WARN_ON_ONCE` in
`___kmalloc_large_node()`.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (3):
      rust_binder: use KVVec for transaction-bounded vectors
      rust_binder: use KVVec for debug_print() snapshots
      rust_binder: use KVVec for procs in ioctl_freeze()

 drivers/android/binder/allocation.rs |  8 +++----
 drivers/android/binder/process.rs    | 43 +++++++++++++++++++++++-------------
 drivers/android/binder/thread.rs     | 14 ++++++------
 3 files changed, 39 insertions(+), 26 deletions(-)
---
base-commit: 40fd83f626c0b57f5efeca1106e612a72695a3a7
change-id: 20261215-binder-kvvec-6c18987bbfc7

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

