Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994346;
	b=pNidbQKaRetWX+AHTrVHNgQIFFDOafAS3uYWAU8jAj8uTgOBP3UCOHJV7bXTkt6nH5j0
	 vs0st7W2FHV1knE1oCiK4keSiK3o7K7Ifq9R5Ex7lQ0o8uY+/bawvsJ6AgNGJLX3capv6
	 fGLaF4OyxS7zdr5dn1MqKyGRPldnrmM/kb0YHDEesWuTggtRZpGsgWkL4gOK1eyhdhC8L
	 2hcxWAo/f41ufijsdRjRbVXiRr3T6vsg2kRmyP+usyMAW8ZJ8K8tUS2VHcin92ca90eZN
	 FMPHu0wevWww2I69fwG60UG6lN3dudXKrujejholB+pQ3UV0z430x36rlvOzSizw3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
	b=LRMWiChQowLNmR38AdpPhGvFyY1TWcMARh8efBA5+grzZfofACqssSrkDgXLxy5/STUC
	 D+rwWnX1ZGT1KMP/JW/Lbcnz/VCnkMiWQvh0Lv5CPxmqBKlPZJSCi7t7oZb2V6IFRgoKo
	 vRwcbV3rgWi1fT9mw4JE9WWsb8vKQiTLDPNPwv3GRg9PSq14aMovaWH6jtYCCVAcOdp+H
	 uA9qXcHz64CMI53qVUjv60DAS2BrM8JuLBTFPRPNwnFByf3eII3vLkMHWNgCc0Rug56Z1
	 uEdSOnqvLWhSvnTJzqBE202kMY+rlULXIYA5CYGTyIcMyfTQic3IBbDHpSB69Xrw+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CF1606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGslucbs
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so687052a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994345; x=1797599145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=VGslucbsO9eyaS7/HySXD+8eImGmJhSPYibtYS7BDAED/nwTHoPOjMg1UnrY3G3POt
         SPLQUkCwFG/dGsZ5N5LpUomCIssOs9/dXlxW4HU5zAsuOhSCslNQKJwT5aLwjbMqQXGu
         A4wqGEoHujNHe9MIik0aauIuUEFt+51TBgkfA48PtoMKDOAi0kxizsxbrCIMVUgzIUyg
         xi45q5bY/i6kXjl700b/wKjpXUE0LzMH2vJWE3rB/xA9QmcKrRorYQV50A/0f5AIVy9U
         4AUvo/qTwWT1OIV1mxoTYV3JZ3QGsq9w9wCoxdUfdsviWu0Aq4oh4e58+AdUW0/Tscgd
         bhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994345; x=1797599145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ohua2FsunKv6TZfu8pCmZRXwuCvLkHNgzQs4MSSUhPo=;
        b=EXKXBmLAW1OWXjcRQzoo5O24KyVQMj+EqqiD3spZZ7JpYLz8m5i6qolXdE+Y8Saa9X
         vWT8qM23BOQHbnYvYh3eyj0ewl6tPk22m+ZE4WWNePkBksa6U9kOk1KJsco0bnNc8OJd
         P8BTa3hAoUj8uUotukmUjDxWTGvYmVsLahv4XaV/Dxd9hsj7QwGlv64PQStqIhHjEMgv
         4K1yB73Dd5Mf+7hK2VX8lPb2HRJWGNF3dalLrDFCiQYjYdie4JR3qN0vPK6pemHZrzGv
         iYFYyDqi1BltfUxA51NZWcD0yREPLQpttBSjbRnaBgrqjzTNxrY/Hr2/S1JxO2ZWPIVM
         aQWQ==
X-Forwarded-Encrypted: i=1; AL+hErHngaYy8Kbt/+4W2xfpm1JW5C+Dw09rY+gtfgNBDLCRYGc8Y48KsREVM6pH68XEgGoh9+eZSY+RXRU9wxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WkQY6y1pRyYjpBrGbc4v4S3pEetCyWoPV3flcj9RCV+L5k/gw
	WNrb6UlJjEJq+dSJL0iHqrVuD7AVl2mmoafgqiuQM4dtXk2FKVLu5yNP
X-Gm-Gg: AZFdTZchlkttbBw4szytEJI49zKvXdP4eFA3z9slX8WdvwRncCNOa5lD6LaQd2tXVFp
	pbQEagNK/oOd2Aw2K/HuShWvuOyVQlQINqIswhDW4Wxs6n3xd7N9lkZ/egAe5oH+GFwlRR5Cr70
	kykpbfpWwslFbCblAfF64v83Yn1+zAoQBUbShQcjcCCdov3uZ8/jWDgNunhLtnJrTpmuBb0Q9vl
	okej6K/EEZslzdXQqcge/s2ayi/IPzGGE8yd1iNU+J9QD9Qgc7gn6ttTeMU+CQqYz478BO5JSek
	rc1bCHTU0XW3gaa1cDrB5zXm8ndC+ZWVzktMCoiKSLm57ITR3uasE6nPXVLwM3T11CAZunfOOO0
	RRwbVtae4/k2784hAlFfPpGyCDqnW9VVwtHAVd6SUoOYLgUq652/RiFa6noeIadaXT8lT+0fkit
	PQAcM71oUjkNUDZf6DvV4c0vOS29s3WpiTvvoJ8Mr74af/tHzOK2bAy5D3npupItPutSXaRO4kt
	lMs/YUbaFTMahCse2w1bwlF581AxRQHOs5y4AZGFgdvQGvQTbFOo+AtmppW3OFaefGXWBY8Yp3E
	kxhvEigW9aGaSv4aKcw3yX/5yKZiMT7RSiu6skEYf7wf0nz8bFkEHEzQB5koo41KIH39l8gH6HX
	vI4y0NZdfxR5m1VmS1bMUqx2EsRTj3cBzxonrfyV81cljlUk=
X-Received: by 2002:a05:6a21:610b:b0:3f9:da1e:970b with SMTP id adf61e73a8af0-41f333bdf37mr2692662637.52.1796994345103;
        Fri, 11 Dec 2026 05:05:45 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:44 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 0/2] rust_binder: use stable thread-group membership checks
Date: Fri, 11 Dec 2026 21:05:31 +0800
Message-ID: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-14-15-01fca8f588e0
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

The second patch uses Task::same_thread_group() added by the first.

---
Shengqiang Zeng (2):
      rust_binder: use same_thread_group() in mmap authorization
      rust_binder: use same_thread_group() for process membership checks

 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 4 ++--
 rust/kernel/task.rs                  | 8 ++++++++
 3 files changed, 11 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-14-15-01fca8f588e0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

