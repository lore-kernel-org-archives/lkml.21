Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143901;
	b=Xs81ItY+rOvzyudwtCpvZm40zK7y2+aPnK2qdBFlbqGp4h+antTqrg+dWKw2ezCbMnNc
	 G2sX/dBkwTY/qgB54GYGXIZflVMk2PmP04o9MiyUfPFaC33bQCoZBfcmn8IUB8NujSX56
	 yApq3d+tDsh7toJixeNMbyCQm3xGTVUO036+cjlJRmZmuqyl5o4QRM5hokF4+VWvz5J2I
	 JDuPGg5ebCAvEHPuNNX2hIvvzz5CO02uzKnA5SLINZ5XKIypskfjzXVZl8NPEQVezuozT
	 w0mBiF4oqtJ8r32XpCvzHnwh64EOZvQuoiA7hkl8VWRZu0arqTT2LI9OuyJTVkRsaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
	b=hZSDffnLu2Vbr22/RN68X4/6qinRELhFemUCl0zfzgQUjopKb8dt3/1iTdhz5empszBP
	 Ndbv/3WLIZwRcRY5bJZBQjPwqbdALrTQAiG3rQsaNmdGjKKXwgiJIrRGJ58T331J+D+v9
	 S4ZOeBbwobjmPLduizhDMguwbiBd2hI4WrhCTF+ZYlhJS9MLF2IDfXlO6eIc587SLlBvO
	 rvh4KwV0Oz531OCIDHMsythJdyVdhvgOfyHd3HH7TfAAwy/rSwKNsZ2zA5zvMi407fds5
	 SoOsbmeleJl6XHyexV5BHvOFg8GJyzQwtlof18zKcL4AyOblKOwt3utbrTmftUGsjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D851D606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D851D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVeLAYrK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4349271c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143900; x=1798748700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=MVeLAYrKdERaoQjw9Jt4U4maC9S04ZZ9rzjiFQ/uV3W0bLH/S60d0pYaOR4WkvonR+
         RSDyO3nqkjpJ7yCXIs9+YTG9JiuDnd0/TMm/9nwBMf8i0sROmT3D8R57MVyZtCk363Ny
         B/YoC+/dOZOt7yxGLNrtetHJbFQ9rIwXM5ic61OAembQX6QKpwJ+sU8CJrTlesNQW1Dx
         fi+kzWmjO82iWGnNLHLdQO+X3H8q/ttAQWAXH1dtfWGbcR9eXDG0e0tZWAVEmVj6OXOq
         zJ8HSEuOAaH4JvzAAGQ9SyZOzNnET4BW6DxswK03tW3uVmxmxvKngh//COmzf63nT3Ye
         rJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143900; x=1798748700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DepBnhLrOtUkbRSj0sZYIba8ObQ61I7zNi7ZTSN7nw0=;
        b=K0F2HXIfsUBFidD0W3wYUKmGB7FzWWJ2p7wxr/LbNqs9XHs62CYAtISaNUdr4uB5JC
         lYqarvnuJVSUzewhE9Ji/E5l/DdjJMGMg02TadrwDCVRQocPvwW0/mCfEjDAYmxN7qqh
         JOZ3f3nK/hG9XzDmxcLUgFBeEEuD9b0+X8a0Nl2vUpr/J/fneA0Cn7PaeepwRaF0DWN0
         afKSZrgP1HXGVnMOm35D3gE9NvwwrpMqbsJJJQgB9HY62Gu7To0WDr0lZ5Ku8y+lWz/U
         EOC7kqB66W0Rhoo8uW23s3t7Np9YlNPf8K7c8Dm5QMjuuLJF0I/Cf4IwseYWh9fGHqUr
         XgeQ==
X-Forwarded-Encrypted: i=1; AL+hErGa8WkrB/XuJmshkDruARYVrdrFcZSPIy8jH7qj0YU01N5+n2Gx+OIS7h++1iplhV0tMwksGX/WCIXFE5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWME1sJHYMfGd7+vxfEnpGs8Vv7XlvWQPHQ1PPB78pWKJJoZ1/
	/kWrpNMujS9kcR/iKLi0JtGlWTr9OxLeNS/4jWDMmCtCUECQdUHmdaSg
X-Gm-Gg: AZFdTZdQJjXEWJ31zJQLcYJsF9ZitMGQm1qW09JOJy+uTmwnO0kRaK1b975KryIgzc6
	p0a9rSKr5kWDkBxXv8LlnEE4oVB12ns7RDFfQofId+ekiOdeVOPcbLd8kUAMk1TPsO61K96Mjgo
	P2sb1aV3Vs0fDUdYljIMDTQtSE/JI/FHKOCbvsIkH7xRmGvmRL3MCqjCDMwzPoGlun+LCVaIThT
	e2nOVvIlOb94Wkp95GOIVGl1oBcEBd/DUYubEi6SVq6Ae1Y6nGafKwrFB8OoELcPOmOamdpm4lQ
	gJCqZwEkdgk0UhLeCRqWT5bDRBCWdcXrvgzS+tTRji8foC1yFr2y40ds+6AQCaqip/W86BScNHX
	TxPmhjHwwKakfpCwnPKm599AMU0QPne4Wwf9z3G9eajkeW7WycgKwc106BIoPmrpOn114fciTVg
	mbU6vtPFpPoQXfPviSLxF4eX5SKQhAgs7b6ZSgS8VOKwXzk5I7UUksshOxAU5RvGFJGFValq86F
	cjKiubzXXrpaBAwGD2392Lgk7m4blehBkNH3UFL3jDzOVDp6cgT1L9/EFT70RD7z1BLn3yrWXUx
	8TLYg1R4O+7owK9PA9DhNxMk6j0ROGzmG8vkjDFLJ27MHL6QKeetaaR5nzb4fA/1ePCvlxH6HqE
	=
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr8404218c88.4.1798143899825;
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
Received: from localhost.localdomain ([174.85.53.2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm52462920c88.7.2026.12.24.12.24.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:24:59 -0800 (PST)
From: Kyle Stanfield <kylesonfon@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org,
	Kyle Stanfield <kylesonfon@gmail.com>
Subject: [PATCH net] rust: net: netlink: handle error return in Family::has_listeners()
Date: Thu, 24 Dec 2026 12:24:27 -0800
Message-ID: <20261224202427.61403-1-kylesonfon@gmail.com>
X-Mailer: git-send-email 2.54.0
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

genl_has_listeners() returns a positive value if listeners exist,
returns zero if no listeners exist, or returns -EINVAL when the
group value is invalid.

The Rust wrapper Family::has_listeners() returns true if the return
code is non-zero, therefore treating error values as true.

Check `>0` instead so error returns evaluate to false.

Fixes: 5eaa5fbb6e6c ("rust: netlink: add raw netlink abstraction")
Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
---
Keeping the existing bool return signature to avoid changes to
`drivers/android/binder/netlink.rs`. Happy to switch to a Result<bool>
if that is more idiomatic.

 rust/kernel/net/netlink.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/net/netlink.rs b/rust/kernel/net/netlink.rs
index 1e7bd0949..23336ade8 100644
--- a/rust/kernel/net/netlink.rs
+++ b/rust/kernel/net/netlink.rs
@@ -246,7 +246,7 @@ pub const fn const_new(
     pub fn has_listeners(&self, group: u32) -> bool {
         // SAFETY: The family and init_net pointers are valid.
         unsafe {
-            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) != 0
+            bindings::genl_has_listeners(self.as_raw(), &raw mut bindings::init_net, group) > 0
         }
     }
 
-- 
2.54.0 (Apple Git-157)

