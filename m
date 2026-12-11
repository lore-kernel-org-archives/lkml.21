Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994355;
	b=Huxazz4nzpSpyfOsBHAt8t0NSW40SLHk9xYprorVyOrZ/PoEHUWg3E1wLaN4+HlcK7jW
	 X7NeH09oc4UP/VrODSMECNUTd8+OsBLimuumjtOk7Am1k9IT/JXLSW5qQv1g3d2Ojclzz
	 DiQkhuzdRn9R6lixjkl9ypq5ebuLfDTKGs451USC4q1x2dA8rZAkfEPNDKPTL5XTfGTZi
	 NNg11fdanMQkioVUP/FJNcngjEm0Cm/UpCRpoa3C6L787iPbDxBMQkuB2iiMl2BwtJkUG
	 0bBTr6FkhGtIw2yq9OuC9FmVir+u7HlIUKFpa7FaoHgltCrQ6OPtkH2LCTWewVay8nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
	b=Ahd4Q/OK3D+GJbGsctCYJzwPpkTL7wL2L+jcNo+BxmzX9dlTCO9svXWpGtzVYW6iA73T
	 +G5BGxEYucXiJhkB3NVyY/U0/2VWi1mQs4iQ2VgLQyNJuBWrxvPPTEIW00ZBRUyqm7HHJ
	 PC9D2KE5xWZAwuKkvaQYtj4oRRTZ2KTC0R+pWzTKL3q1n2iUs+U3AduGjWkONcwS/HnrE
	 SUy+/f3axhox/FkWoA4T9F/CgRwS5stWuzs+9opMQ/BEOvFVrKDbLBZjvbyFp/7UGXJfP
	 SLF0bMowBF452zC4XD6btICN4m9EwF4BTbo9+L7p+OQ6WrBa714JHrsD4Pq09NcTdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rvmh/j/0";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC00606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC00606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rvmh/j/0
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso452315a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994354; x=1797599154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=Rvmh/j/0km2pZgQdlXDIfNpgsJ/fR5DUPbkO2x0PyXzo8NyeKeTEx0BwB42Txgx3rI
         pWLpI2d2MJn3IiXl1iYwZBhBO3CjFodrc6o95sIEIEZM18Red/fvnD6lNhsL1/dRMffg
         zDJoYfx+Np6Ibiya7LdVQVGWu39BWxjk+BTNinYIIheyr2DLsbjNdJhMkGG5Bov6sb/M
         QG0lnSAZilQCQYkPdX4Vn1plvEDVoRCB8TrFRXNuTlVgoiD8UoH3SwEqdjNTYd5b7ilh
         DaOaiyYFdocGv6eTRfxcG2xc9Jl2WyRkNFkZ8SAsrYQSfAABZBkcCZOsMaeNUEDRsWIE
         89PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994354; x=1797599154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=HM3sGvo+fmeM/3AQNWAChQ1UqfJC/ObMNODCWNeZ8VRSNC1vE41517s47tV9W6IkMU
         DVXLjveD9WMtG1IrMmbKI6LKHEdB5AWtFdXLWOgFGMZrwR7azsFQ44GffPY/CU2cB1Td
         tJ4jsHuKAhCslxaH2kYVDbwPKR0FopNKC9GR92aDUK9NV0p26o5Bz1od1YAozUp7j+te
         BiKrk6vyrwhrVh/8YPqQBJtQ+ic1zOZXI6iM+/T3RXUnAd0TwTRlEhUyHAn+iy5sEob6
         ooqmfIENsOdN9zr6R0zJ/CqK8hADuA/C5nPeeXznl/lOx1T4elFPyCeHSyI+n5vT4fk/
         CRQw==
X-Forwarded-Encrypted: i=1; AL+hErEJ1LQFdi7PYmYWGTb2IZhKMbjmaqE2NK0skIta6XjSnL9G+fHnMQtjTgq+1KBRz/sC2MUJFqb4CWuFP5c=@vger.kernel.org
X-Gm-Message-State: APuU4Z87BVEW61WAGc4I5E9P1NxYxlGL2vuIlrjR4dJNkifco+imtZFW
	IfU9Yz8TD8EZEJOdUZbJTf9uvpVjfTqg4u7Uc3W77WPKkp5Eeifo5pXy
X-Gm-Gg: AZFdTZdhx27404iUzD+guPgAK1HWa3efFVPbFiIJ99UXdFjfCijzCWogUEPCz3OGZmc
	HmPy6WSvZRpDob27CuRTvnRIPXfVA0VNIg+nOxZT0sHmyiayqAF+ALoUSTH7HMZpnx5RT7o4yN5
	yBsfFDDVTwEOy6Pe2cJItWofYHpAeg8pH8m1eyJ7PA+iN/aIMYoqzzZ0hXNZBHlQ5dZBIQvxJFk
	hl7HpTNcNkP4p+LHkvzNlJEdaKmWe+7DfbAMtljvMlYDAT46XACXij6N8f4vxbxwL03iLGbB5kN
	uIgwljjE9LD0craT3eGAqFoxXDSH+owXkM3AqIXtFXby5i+dFxvcOyQ6lfAvvCm9pCkSQ0HcNby
	DFEcU6MNtfX1uaPqR02FPy9POhQNcK6buUUl8ZxUqPFtx4m9H5hr5bBVOGQoZjhmHXvvjFPzQyE
	CAqOHPi0rObbrGbtToKHytd6O9C3bwJd3RefderP3raO4EZ9zCwJx2uxrJHx9h8PRXJuZhPRJEi
	Sa7RQW7vVIi+h2ZGV+pmJHjW6/AJ0cmBgT5CbFOe/ZJWiMAMy7BZIREy1x/yszLNWYA2h4SHDAB
	Htm+iGDJQaGrrZlJVZ80GNPVqDpJ5QhMx5JiSYTKe6r4WnjuMUlkiygmRWl05GxGYehhCnfEWZh
	v8OZMGTQo2KqdjHsnhWn4Oi/25Q==
X-Received: by 2002:a05:6a20:e290:b0:3e2:2c81:bc6a with SMTP id adf61e73a8af0-41f31f8c958mr2823352637.47.1796994354033;
        Fri, 11 Dec 2026 05:05:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:53 -0800 (PST)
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
Subject: [PATCH 1/2] rust_binder: use same_thread_group() in mmap authorization
Date: Fri, 11 Dec 2026 21:05:32 +0800
Message-ID: <20261211-binder-review-14-15-v1-1-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
References: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

A Binder process keeps a reference to the group leader that opened the
file. If another thread executes a new program, de_thread() replaces
the group leader, while the saved task remains alive. Comparing that
task with current->group_leader then rejects an mmap from the same
thread group with EINVAL.

Add Task::same_thread_group(), using the shared signal_struct pointer
as the C helper does, and use it for Binder mmap authorization. The
signal pointer is stable across exec and stays valid while a task
reference is held.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0014
 drivers/android/binder/process.rs | 2 +-
 rust/kernel/task.rs               | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..36d328865954 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1779,7 +1779,7 @@ pub(crate) fn mmap(
         vma: &mm::virt::VmaNew,
     ) -> Result {
         // We don't allow mmap to be used in a different process.
-        if this.task != kernel::current!().group_leader() {
+        if !this.task.same_thread_group(kernel::current!()) {
             return Err(EINVAL);
         }
         if vma.start() == 0 {
diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index 3336df493dec..81aa5cb33661 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -217,6 +217,14 @@ pub fn tgid(&self) -> Pid {
         unsafe { *ptr::addr_of!((*self.as_ptr()).tgid) }
     }
 
+    /// Returns whether `self` and `other` are in the same thread group.
+    #[inline]
+    pub fn same_thread_group(&self, other: &Task) -> bool {
+        // SAFETY: Both tasks are valid by the type invariant. Their `signal` pointers do not
+        // change after initialization, and each task holds a reference to its signal struct.
+        unsafe { (*self.as_ptr()).signal == (*other.as_ptr()).signal }
+    }
+
     /// Returns the objective real UID of the given task.
     #[inline]
     pub fn uid(&self) -> Kuid {

-- 
2.43.0

