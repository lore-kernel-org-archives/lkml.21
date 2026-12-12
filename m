Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086590;
	b=Irq43yOjasTi7K9kh43c58xk9OfhrWfQzepFmDIQeF96Aov3iEnyNiP6zs9Au7OcLat7
	 4oLNNGrRRlQyi9KbabRIPa17bx+zVNzaVqWuO1fQlwOptCHqRoFawASwpqQX50HfA+CSq
	 MyTXQAMC5svO/kaUYp4xBpApXO2OOnPFJtfHipMRZxlXoV2BuYHr5W2FH+JGKiLi7jZA0
	 NWBnsoclZ0J8dyXgGM080vfGmjhn05bIQUSct/qkY202lKeoLYh+g/EcBvVvRyBoasjfK
	 LSW5MM6r2NZQA3rr2Bur2fDJXAXVw8T8OZi9KRsOowRhcmOX/yRjpsC9u3DTeIjsaZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
	b=BNoZsMyfJ6W1msZ6TOTNZvPSxvpByYhxvcTafOMYQc6X/tFCAuiDi2b1+8uLXUfQXw9T
	 yY6A6+S8L81ByIUXnMX0BCvdjXymOMuHindoE81HnUddEE5Oyfn7S9ps6jm3DB0At3KwE
	 paX7D1sXtwRMNsmkD7gEYMK/JhtUR86EMshU/Nua8zyexkNGdRPHwFJqqMXmOT+qeE7bf
	 dLL2AwSgnO7eudk35Z/TVk2urI2U4x0+UPJ0ukCzmezRbttrltojLKJBQzthaBFOwXVaO
	 vpReHbbm3hXDREq3PvM6wJcGrqhyr6UURvP/ApRTU7Uoa8nVloADN6qXuKGZMVV3m5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQrEaL+I;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55644606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55644606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQrEaL+I
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso11454675ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086590; x=1797691390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
        b=eQrEaL+IPJ3KsVv6NY/tVPlPBlEVhqn+mjSbcVyesfrSfxQ4kKnXmOSWU1/CH36VA8
         bF3prdf4rIULw+Cs0/RK8k9ddrTogufcQArf0D92tIPevMfktjVhwfTfCl1OGIiloZD7
         12pNKYHjY84P8lygmLOTsWwDQ6NIOzqwiJURBkoH27j9Cfk9rTie5luKIXGb8o4cjWUG
         BHkc0ZLqpiGxI9FnsCUtsfaK5Popd7ENzhqOiWZVMjH/kM0ie8QL3TQymKJvUqLhlm0e
         OQqMHH2TW8cjowg78lOaHlKEd2UdverYLWtIa2HWVZrVMo2jDW3MDc6rfqhrJplc/lv4
         K35A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086590; x=1797691390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tjm3lzLZ2TTdzCxxS0ANdFk+V4Ao7Fcb/CaH7d2baRs=;
        b=b7IyP+inQrj7Rg71p4HmZP9uX6kG/ZEhemfG+SzTLSbxzRIyqrYeMG+TYGh3mGLXdT
         ilofHBOs7XX9/aLQ3+aBE10eDcuvIMavJ//lVWFEK6fWiKW9WFX2c84/wS6MfmGzobME
         MAW618j/KZmoTfUfXgxQMB0VkPRgnnJ3D6xalUbCoorMJdLFHU9wGE1AycjtJOy5NEd/
         zJEt3GeOYaULf5FbxH7LfALdQvIkOTa6ZwlmIkVlgu8c2uP/A2qY7SniVFHEaEed9TuT
         Jt23dumoYoLcLOa1ggn3e2tUT2D+R16bElxm+03leXj0PTxGlmDfDmeEjOFh2MdYqNTr
         AdVg==
X-Forwarded-Encrypted: i=1; AL+hErE9tes/ZBg6Rr5kvg3casR+H8jTUwFd/sug4bcgAhVnzKzazJqw7g6sOAYt6NjsXYo1D8ANCqiV6Liqlyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1GdRswpb+ioLpf6aCDdyg7RE8oYTVT8g5D3yKcwicxOdusAL/
	IPAyTdFJhyIPYJQiqv3rJyGTzTDFvFyB6f2I2ssL62MtSaA4HCWwBjJn
X-Gm-Gg: AZFdTZe0aT+5C3mNrK+xbQ/M1fff5u1OEvUUd9pzuX74dvyMwjoNWiCnZAZI9/MPeNJ
	09bSwxJ7o96m27QQU+udwuOEYeTcifcwJyt/K0rq3Zx8bU/DSlAOdtZsI2X9qnej1/00h1Vy67K
	sy1z7ukz5e6YQfMBS4NHEMdnYnwFh2KdZD38LQ4BgM4NqwS1kq1J74vJiRIyi49e1137SK7qtSS
	YelV7FTSi+7zPwQcmcqtlBIg+iSsuvBSBC6sPsSky4zDBP3TWSWle7LOu13PN32WD/uP89altoj
	6N95F/j3fNVU+CiKDiC2zMtz4NhIVWeVJfX6uwISLBooisokZZ2fMskCeJ9iDFIL2EKFBt3sEyv
	/xzkd2Zf5VWOd9QfvuvS8Cj+chID063WnZGzztqq488F7Ca/NKdAm4COxDlE9C9+Z+0+/9izuVi
	/Mouzu8mMYiSocuhBeXkwZXJdiB61wbQHIGL/yIsdPgvIt9IQzBMW+QILbIQFplQe9XDo4SFTpJ
	6uIBZuJkPl5Da0XE2PQvAKCRPf/0VnwacQxSF9OEpDuGmhsapMoIJBpEW/qHH+/9P+VBmIFFAat
	CX/CRmRhuZ/tP9Yz7FkeCTs6yfUYs4kWK52aYywoSRE5FVMX3oHfvbNvOBZM6r26Wo5DFM7EAMu
	taRSuh2l1/nv6FdkVFovvK31f
X-Received: by 2002:a17:903:4688:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f4a92b78e8mr10362305ad.29.1797086589625;
        Sat, 12 Dec 2026 06:43:09 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:43:08 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] rust_binder: record extended error for failures without errno
Date: Sat, 12 Dec 2026 22:42:46 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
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

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and the
existing reply error handling. Leave the extended error at BR_OK for
BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

-- 
2.43.0

