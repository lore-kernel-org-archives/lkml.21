Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824574;
	b=0cTUxcxcCUcCJW42j9WOjNn+KA0fZALt4Vfp3s3uMS12G2NXY9d36HRCNYeeLILSmlVh
	 Rsv0dnePsBpJmiUCMaP7UfQxERtbTsq1/3oBMsQoDG9qrC8HKPKi4hLlqur/uaaRmqUKk
	 SDjJpR5aAQqMRDCLzrYPozw0j0qJ4acjGzcciDNUG+LJxUttrqbZ9GvtUZKsqxUb0ShKX
	 jh1KJkeUHJyv55u1qYmRMK1TTv7FAEG1ST/lyJydcP3En+4yXnrBTWaEC1J9cXDpV2piC
	 BP6n3UP/tMiuQuNgrlbu5sQhFCT9r0f84wYHh0q4Oi3s6xj1uNEn4AUvHw5YMjgMKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
	b=ee0STYI35Ikuds6uvAq45hKtDslDl07UdoKwvhR1NSxGWPz8zArSYksHvusrQ42Hu/EX
	 Oxx9Q8vH6aebVjm67r3VaZ1Ian9+0xEf76TVoOOoniIIaMTQwqH0W8qx+Zr3/TeXzN44G
	 UGto6qMcnJrqhilbEM2aTOCVjlhKEORTCtDy/dqf548Q8DjTDVyJfSUSk2ueTJSaVTwFu
	 5f1hIfyHXQJYBQYgzaRq5tYgQtcCx+s2Vfj7xR3BSxOcDOkZSgwULbDQ8qBbQ1edCbvoR
	 qX5h2HCgFGJJKpIJnNO4ahZcjisMCzYhQf6DbtyGil+cw/r+Hg6C2p1fWqd41aECNDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJ4dNAul;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F879606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F879606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJ4dNAul
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f717c96531so52128425ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824573; x=1799429373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
        b=WJ4dNAulcpUf1N/u6AuMhPizKsbincfBhGJjwd92XGoObjpD8dQmojtZgWoKhZxr5x
         A/bYh70loxC34Q8EqtrMPGRwA2FsdG38vlni9+qkHLNLM0VWDsTzB7vpDxDpoAMqGmSZ
         zRVsb0vydYfF3hSDff+OnN2uS6tuQiEb9QjzGRRfxAV0Rdp5lC7q7DBJOIVxd7dTto7C
         Wt7XOGqMwKF8tiZghOzFTFc0IIYWKwpRTizXb//0YqYtTLJzISmULCeKfCMpcnMeFwdT
         JZ0W5pEC6ndpt0At7I2LMP4NSaKbfwQb7u0MRm9IUbbkrW+a3jCuXjPYhDroRQbCEf7C
         xrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824573; x=1799429373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzW7cDbXPQ/LF/B8SvVxxiCdWv4v5pheTl9dgmOvdzg=;
        b=cN9CpYajQk2Zrsgow+rMlDK36WaYx5/cnOLQ9EGKTuzPM5mNze8b1P7tRI4immVla8
         ImgII+Kr0H0ymZPzwHHoNcdLZuAYoveNFHtzHAxKzjjprBBetwxSbgMfEwl8Y9UFZc2h
         vDxNuNdPBs+Ga9knsJsd552/PkOuJjVbIMUtANaIyNPottR7C4WVgZ3jf/4JFOquIlsF
         2Hac6MnVikFZ1enzw8HRvA1iA1lS90UqdBjeOiEgjR5/Y4s+uxvxnVCOSMxlBfy1fMuB
         JkIsC3ttjcICeFd4bViVVxoiJrVOyyeurdHsOTdZA7C/FFZax2YV8k/CGqUOFQrZNBMh
         D+Sg==
X-Forwarded-Encrypted: i=1; AL+hErEHBdjfXwKJoWGKF8l6/8Lxawhfla6sKMmlMO0hnB1hC/DYglGCnKt59JPaOQhN/QkOqQIZ7nb1dWxJ23k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4yz2SSVj8z0uE+dd1UflKDRW21O3CahI1fQxeGdTd3W/Pu7Qq
	cBTJbJWKimo7K9pzz17xYwOU0kOarWzawel7yAaqQ7uHpjJnkKf6xDgC
X-Gm-Gg: AZFdTZcW1LyYPOaEv/zNREMgt3XIhBFzhZ6xeO3Oy1mDtWGmSe5QqV0wd3GNIaUSlVU
	3grMczFAZwasZwViJSI9sj+Ossq9/67xhSDN3mRxkfNRVmHJxuodLCJ69feNtv9u2L860Vdt/q0
	OWwjx21swcYwC7eQuFjK6av46eRHeuvgIZnni61/pUMY1Q7tSj+/iidfM045weXwRr7IwvKWHT4
	Mbh5xfTn4wcXZpE19A/lGdMrCv/KtTLlpDtwT9KcN2lSz9fD5xCRN4sSV7xwdFp2IGPU3SGd35F
	GUXZ9BcqvqlDQLicG2sGyM83LSTaUbOEdWdCrHqwiPMg04cOXS2yZDmFZjKuGGhQhavFI5FJ8id
	c/M261rKQWFNW9lV27b/fiDjahgtXDPZnN7FI7FS6+TOAEFrQ+AgpQq3pqHHXkAbVgWTwjlAC7L
	zl8rbxw+Nx/eaObYlYMai845dWdvzhFAfN75XWjc+zNEC8lJhQrw7Nbo/E3x1EP85djWw42PT5g
	EfWMyrUqrX8BZ9lcR8C/kxRNiE1uNvxeJ18jDNL738AFqSKg9XlZrhcvxyQ0gxDgA7nhhzlsMkl
	+MgaO1aJh74WH3//rfj0fT4JQ+6E1l6j51tqtQ/m9hUYdDjcvvsM+uotVnAUbTrailvj+KW2YW4
	VPVnM+D6V4XA/jgqPGdFZxjAi1qq7HJLk39xEnT0So/g4NDotYeSgYbautx2Gk5zXAhpMnd6eZX
	8S8Hu+K51B
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr24049184a91.63.1798824572779;
        Fri, 01 Jan 2027 09:29:32 -0800 (PST)
Received: from localhost.localdomain ([104.28.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm9821211a91.0.2027.01.01.09.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:29:32 -0800 (PST)
From: Kunal Chandoa <kunalchandoa925@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: task: mark Task::pid and Task::tgid as inline
Date: Fri,  1 Jan 2027 22:59:20 +0530
Message-ID: <20270101172920.24617-1-kunalchandoa925@gmail.com>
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

These methods are trivial wrappers that only read a field of the C
task_struct. Mark them `#[inline]` so the compiler emits a direct access
instead of an out-of-line call across the Rust/C boundary.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kunal Chandoa <kunalchandoa925@gmail.com>
---
 rust/kernel/task.rs | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index a989c3f67..ac42b9bfc 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -228,6 +228,7 @@ pub fn as_ptr(&self) -> *mut bindings::task_struct {
     }
 
     /// Returns the PID of the given task.
+    #[inline]
     pub fn pid(&self) -> Pid {
         // SAFETY: The pid of a task never changes after initialization, so reading this field is
         // not a data race.
@@ -235,6 +236,7 @@ pub fn pid(&self) -> Pid {
     }
 
     /// Returns the TGID (Thread Group ID / Process ID) of the given task.
+    #[inline]
     pub fn tgid(&self) -> Pid {
         // SAFETY: The tgid of a task never changes after initialization, so reading this field is
         // not a data race.
-- 
2.47.3

