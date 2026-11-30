Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033878;
	b=0Y0uncNsRN8ZL8iWAyyUrvhIYHxCv9LbGP2n+OdDzRH7FRH7D0KEPCo8AEG6n/rIjiB2
	 WHttQNFfkQI/XxyS77QiCzl9zTPUPPC8aCRhdzKnsPruzJc4Nu3pCdmyA6j/E5UEle4iV
	 4MFVycxYj+7klhgHH/FvMtoKKJAKuN+ArWxJzmOwXJngbYk2BYxJVreSY5XPK133isa3W
	 o5tfzpUk9LBzPHsaHGU72yzMoxnEu19RI17HHzYlX5Y0wVYeHlcj5+Hil9oBgkZN2rkgl
	 vVi0sualOIeyrGnbUs5bhfLmIsvcQAqmPWl2Xo2XViHhqjlc+8wQq8BMN/4t5XY9rtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
	b=ZC33OeOr2lJzyCzDdcl4oJjNgkv10HU/lb03mIJRIqW+88ypiLpZdLjMiwOxjbWqXNnq
	 ZiP9juM04jwDzZWszCCP6R6WK4icUItM0ag0urrBNaeQZWqGRL42xbPyrdKbzHWRAoYzb
	 w7wlSv718ju4bKsTxJ3svMtE9FM7Wj7P5T9lBKNJFSXhK/fVyytEBxz54lNHzb51fW4n2
	 uyRGxUXSyrl95R9E/h/nIQ47yE4h1MoGIPDiGsc3wLfLnx/iC8Z6ziJzTfNREM9NUGb6E
	 DQrwXwoXFq0rWxGE7ihKIb3tR9Ej/2wQkhH2FSUkMwONO917EdEkomC0yn8V4dHG+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJ4cwhZZ;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB293606A6AD
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB293606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJ4cwhZZ
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4915ba023d4so6615936f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796033876; x=1796638676; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=PJ4cwhZZLQ3POqO9rFLL/PwSPYc6rfeEwQfRej32jHVLoY1WKxNbp1cCbZcrBKFyWK
         X5r85jmVzXGRR1Y43FJWisVzdZ/2frZQadTo1Nc0vxuymP/rk3qkrt4GwC4C1gTlkEvM
         yMiqObgZMCbxSXk7auv+ArI65rge0vCfb4j61r/rmY5t4bsaIbSglgEkicQijaC03o5c
         DSm0cPrPgG0Ld/v7DGhZBGpl5FBe17omqqQI7ZQhWH/PMb3ZRQESe1MR/Aby1k8T7DSl
         b0iCf6lP05C/gxlHcPixem3dbU1h238A+lqDi/JGCJ8tQ4JGcSWiGNEKuBCJ1wdBs3ZJ
         O8og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033876; x=1796638676;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=2YcMg5hth4dr4nr/6s7ox3BlGWx1YwIf/rUhNU+v1h26wjWNGcz7Z8Sxr77VoPnsFh
         z2LrfvJavY7b4AfkeDXkCmZrKJ13LvVbyEJd32xaacZTSTXkt1yH6SLdPA5dzzuS3xbI
         /uRC6JN3VLYrBCdwBtILwrRpurbjzO7WTAnjTh3L78bO5lnwYzd1lpBP5pM/HQ1n0AEv
         /wgjk8o1LA1p3WkwgGRN1OQSxjrQBD1+mrDYPyTPCWBNvmLBsVx0vAXDQKK/0NVMQIf3
         aihm05cSSyo1NlIyaRlu6uOuUZkVZtR8Z1oQGNokZ0EhorS+nlA2Gg9zgj27UeIpsgfq
         Xabg==
X-Forwarded-Encrypted: i=1; AL+hErGZBic8IWqZytQYQbyp/G3JaGVerSY/c8NPO5Ow1WSlUHxxiq10T7oJ/9vsGUIljxbvnSp+VjJbjTICSYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Fkticz0uodcupc7NLKGE5UrqArG1cPl1L3zAuxTbf/ouwev0
	rkfd5FOh1F5OylqZIVGMoxvbmXUvmB1gypTOdW29E4XdN9YFNlfVgHsfWwOWSCH/0THjexfp3yT
	+CdNGYlEg9sMlHUvbEw==
X-Received: from wrup12.prod.google.com ([2002:a5d:638c:0:b0:4b8:ac9c:7ce7])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id ffacd0b85a97d-4abb27268e7mr45609103f8f.26.1796033875788;
 Mon, 30 Nov 2026 02:17:55 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:43 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAEhNDWsC/x3MTQ5AQAxA4atI15qYIYqriIWfoglDOohE3N3E8
 lu894BnFfZQRQ8oX+JlcwEmjqCfWzcxyhAMNrG5MZZw0BVl648FlY9THUpqMaOioC4lyssRQro rj3L/27p53w+2aa5pZgAAAA==
X-Change-Id: 20261127-drm-ioctl-return-i32-47887b37769f
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=5YO3Hmn7yp44keQzosdPN9wwDPvLioxy7aEJaJF5sUQ=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1OaP2QTx2P+EpReErd3K2NMr/XqbC5XlRSQ
 SDOQsZle9KJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NTgAKCRAEWL7uWMY5
 Rue8D/9DlK8EyFjCtBXZ5yhhhKqbXxtXfVL7ZtEt6zDM6y643lsTssJyRgvgLKyFdBn5eusmxrH
 hsWWu7oLonC16826xTC7YJgd3Tz0Li/wJLVcJpN26Yc99wMpslsKUUlS7pz58uzy4REfdqSpaw4
 M16jXuxRKIpZ26EBSWk1tBkJWYx5eo/55WREDVYXFgG7l24/DyPBTO2CUgcCsZuwhMPlXCFBwnh
 /2IdUEph3gWoR5mUtDxZ2ckZo0jthnEk7P2iDxaAkwMDwu0Z4y06rZH7BH+2H8mh0ldQk+IURl/
 nJJZq9grlJQ0fThtwIEv5PEmWt3ANVpPhohkY3Hjqgsv2jb7n5HSi/46DEmYIMPQwiTHtCVSFcy
 Vv39bD5DAZ38B7yRVTEqddFoolTQ+OF3/T9+DXb7fel2vz+Wihb6lo4W2re2HewTH6RVUWnG2Ng
 shc/4DF4kIOB1iRs9sJSl7fH14kNRQhBDspHxmlnDY1RdGfGDlef01ZBJJhtElQhKJd9qZww6TF
 tou6CPsKq2Li1C6gu/hjYbnx0XC2KU87FHISRw8VvpKqcxBKd2mkTRxew7NATqvKddOa92SvuDX
 AzvpPxwhsi+hWaUoKO/M8RCn+WKQ0pCQgk6h6rnuqikwNlighmwpy7KMmuvbWRZCAMwazDeEFpm bNqk9zRKrrH/bEw==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
Subject: [PATCH 0/2] rust: drm: ioctl: make DRM ioctls easier to understand
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, nova-gpu@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

Two small improvements to `declare_drm_ioctls!` motivated by questions
and feedback from teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (2):
      rust: drm: ioctl: return Result<i32> from ioctl handlers
      rust: drm: ioctl: document declare_drm_ioctls! arguments and assertions

 drivers/gpu/drm/nova/file.rs |  6 ++---
 drivers/gpu/drm/tyr/file.rs  |  2 +-
 rust/kernel/drm/ioctl.rs     | 57 ++++++++++++++++++++++++++++++++++----------
 3 files changed, 48 insertions(+), 17 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-drm-ioctl-return-i32-47887b37769f

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

