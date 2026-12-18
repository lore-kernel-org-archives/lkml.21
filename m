Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580018;
	b=IITFoSxAnb6QEXaSKbLDtaXiLk3l4FqpSe+9Old7trj/2Y5gE6CNn32zp/QJsMlSA7ae
	 +yW3V7QI+jxS+7qByIiUToz8BttucQ3p7IcGLY4Ztc7LaYw8yNi9A2aS2Ikibt/xOCJhg
	 ISLI6CWmNeBGeiR5G0UMVoo9t8vuVNnqkaETucu4lh1ETozhO0oUU033IHpgsIIwd6ZFL
	 vd7Er9jCnbvQmJo5rKca5vrgf3j/5upJamcO3PUiAi2NUyz5RAsBVmvM7NS+nYRwI7ohl
	 FYMEGNXYwX9dv9K4fNH1QXhvKFpGU32RZ5Ppt9kQBf2mPJ0XZn9AfzRW+pQYqtrrtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580018;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Yi4iJzmbrnbSAZ/ldq8fc4GsE4Qkemy/v1GnKf8oyfs=;
	b=IsmRgcN7bbYGacpLQLIx8PN0VgvxdU/hGMkdbfNVZyXW7XMsDz9U/rDqYDNwjWR/X5Le
	 bwKxnkyeGYf/oakR4PwwCnQmjB/Vb+CZpy6wTljPwTjyf7W4Wj+fzvGp+LmfBHw7BhWwF
	 TfETZt/49LqBom0dkYQ4zYYp/ETuh4xuHK7YxaafxIe7M0Vkn1ZhsQE+rX0Wkd6h+/6DX
	 LduRaocuHW7imjX56ROpm7Ah+DZTHFUe5A7MfCpWv9q+L44ff81p9DONKzcjGYhwwhGzq
	 bpDkKlvNWKuAIxlezf5K7iJABwEddWhXw9Dbau4ZwLYb/l/2MpJ5GVnxztDPPeE57Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om1Qf99w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB05606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om1Qf99w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231CF1F000D9;
	Fri, 18 Dec 2026 07:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580018;
	bh=Yi4iJzmbrnbSAZ/ldq8fc4GsE4Qkemy/v1GnKf8oyfs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Om1Qf99wCTI6OqedJnaSwshsPXD9388G7r1VZc2O/AKBHhX8HqFqz2A/HcguHZj8e
	 jwmLcjgPlYabj6NgujE1V6zX2M3i8Qu6fBSxSn8PIgrk7pZHWuDDYx0hZaSzTmq+Sf
	 q6QlB7OLTPHNbitY//xgwVOPQ52uc9Vb0dqqqECHI6rJJZjaNtdDVJjgGU5YzOHdYA
	 iKg2GPhR/5V/KqLYSa63evtwWSjwRn9kXIX1XFRtx72l6d//fYt6eLb+fB9OrtmEBg
	 ZV8B0afYg7n/sIKyos//GIwnFFC0AEYUjJ2gFK8I2XECv6OxUKZnh/+hVztpqlDD8T
	 7nm76JiA3LaHQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] tee: optee: release the supplicant when its device
 file is closed
From: Sumit Garg <sumit.garg@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-optee-supp-close-v1-1-4e0b14f3a97c@gmail.com>
References: <20261115-optee-supp-close-v1-1-4e0b14f3a97c@gmail.com>
Date: Fri, 18 Dec 2026 13:16:52 +0530
Message-Id: <179758001228.13118.16175137213317397575.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=512; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=kkWtScXUD7WHwgz/ayT2xrqJkZh+YeSUa9mu2jCEMaE=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVnrzfYqT24t9LX6eseUFW3/+/y0j+/tPVeF5BNNsXe
 /FbVbHGHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARA2WGf4rPOPcZZXau2jLD
 VvFMy5kJOx8c7I2U6jCMrn9gNtHajpnhf9acmo+ZjNPP3bj+oefYkv3PXA9caj9/antj8I4Fofp
 W3/gB
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> optee_supp_release() runs only on the context's last reference, which
> RPC shared memory can hold. If tee-supplicant exits during an RPC, the
> next request waits forever and a new tee-supplicant gets -EBUSY.
> 
> Detach the supplicant in .close_context instead.
> 
> Fixes: 217e0250cccb ("tee: use reference counting for tee_context")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
