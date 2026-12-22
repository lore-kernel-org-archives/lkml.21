Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910599;
	b=BVmybagTp1AoAWG213czyGkjkYPhs89Lyc4Yi1lysVm4KbsMqNg8IRiDYOmQHVDjvglD
	 QbS6HcgdQOo5WC2GOJwJOqR2dsoScWV1FMjT5vdwsuCjiE6T5Jpt6A149ouJPCTyIZ3gi
	 9CYcjRXFNkhmZv7EGE9oJieB5pfZQbqus3kD4e0ScGxGHru5MSvP6SSDCX9VSKOmpfKo+
	 e6ZI94xN7jBeTt5MypU0npL//zgeM8lq+lL5PqJAVP4k1DmSzyeB3CSJQpnF4GOygrPs9
	 ezxB1TMg8HBBoou3SYtsUkSh1YCETNDQNwXV5qxoD/M+Api+ieWFQTWIRqiRNtM6l/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910599;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gxP6U6KraS+z8PkWkyOXT9r6uo0RZImMnDa+dkEH2Gs=;
	b=R2jDBpt01K6fpztr9dhJO78RTPNtq41UQ+xYUyf/62Lf9jZbNjfuAkJc33onuqhZFpQ9
	 H9PAUVEga+PJl91ZZ0rPSfeuxZ/vpaYSuOdNA+BuVSI6jx+25e1J2fYyIsqNRYUt7/4oh
	 s/cgmg3KC6Ht9aGBkYcCJFaKLM0EJqw5S2aljFatnvI/jjd5fpfsS+58R1AK8DgrL/t6Z
	 KejwV2HTR4xlj1vHLFtD5GGVe00jdrrLvCEuTsZ/qkeoOZQ4FwNRv4VeNefLI877EhoDj
	 Z/xmzsfxBXcBLeFIw+qKflghs7kPiEaICmdHDg3wOGcHhM76h5O7rQLF7XpEXdhKtSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktGiv2jX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE319606A31A;
	Tue, 22 Dec 2026 03:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktGiv2jX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5BF1F000D9;
	Tue, 22 Dec 2026 03:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910598;
	bh=gxP6U6KraS+z8PkWkyOXT9r6uo0RZImMnDa+dkEH2Gs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ktGiv2jXp9suP3Uk5OKSy1u4mRcOeaEE09eS3EDTOvago//vR+AcGHPh6o9k2cVcC
	 cI+W++Ux6bD4AFvBsPIE+ThmLutLfRnKphnYKcwgS5VkawK8IYbi8scvYcJGF+yBYR
	 qlFLyQtKBu3LdO9ZgTK3KwWVaHQEYvl92/kNDaVyISTzymPsXp8A2Fj5LC1daR36Lc
	 xanlCJjWlw2kiRBNDhYwcZ6v616PxEyuCkbpCJwQjM8DnA/zkrpx2/0akekch683A6
	 AoByCxh5Ys7AtMvaQSOtt2fMWsiuaP0HYtYPyJVHZIQba0W7UdFr3yhI1URjK1oVrL
	 VIN0ridZoQsIA==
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
Subject: Re: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel-team@meta.com, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
 <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:36:33 -0500
Message-Id: <179791059379.2593083.4269672524436675885.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=503; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=LSMyy0z70ylhLF8Pzp5S4cfWMD/lAJX9rS2s6EAqCHc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfBDFYwqLp7MazM2FkFoamHIKLNYSTQ+YArmz
 u8avalUqs6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynwQwAKCRC7dyhM23N6
 3kq1D/9wrlHsxdd3NKflq+eXX2nVMqkfs/+GgFe82tnD1l+QfTyFqNnroO5DloOPM733YgW48On
 VKRwG2Sf3xV5yef8C5xS+Mla9Z5Ha8DnjVrHCsE/YIEM9JDagAz2VUB9ttq9r4U1Hm11UvRavde
 JdHIpOdowdqUwGtAoQbcVwqRpXBMALcxMf5aZM82nysKEQ1i8dVJgLq0SVAo7KmwSy7wkOI0gEv
 yGEajrqHpgo9YkmWVX8rU/jEAzmIDeU2OFsED+MvZCTU/LXKVh5pK8dtJsqCWxPlhMNa8zNfwHL
 Kz9T6ndmZ8PZGtUq2gFPF/LZsOd7piJP2GJLAUq/+MML6ikzT7E54Hv1hwO+KL2uYSq+WcOoFf2
 c3CGYfEzo8UyAlAQKFL3zowB3lmmOLM47oteM9rEEgO6AXWjIWoOsd8Nch2SkUVWYWv4Scm9b9l
 QZim07fe799A0TY3/bK1RVuuI34Xs0w+WIL6kp7KndVaway4FnY7iN1+Mu6ebiDG5dixlMgxX9+
 Y27jE0khonXCULVoZhG2+qqkMhL1kE0w0OwKW3ZGRiKUxGIfQsJWuKl1qDR6/3sXCmybCE4Y4zv
 /64vZFsQYVaWTZ+NAwF0cSDDGC1lyQkQwfV8Zjo1huw8mt1GX0JWHKSbVpJBl9PYWxWDMD91Nh8
 u+gWdxyo9/+1UBQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 08 Dec 2026 16:38:11 -0500, Chris Down <chris@chrisdown.name> wrote:
> Since x86 moved to the generic crashkernel reservation code in v6.7,
> crashkernel=size@offset fails for any offset that isn't a multiple of
> 16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
> easily have over 1G of free memory:
> 
>     crashkernel=256M@1000M
>     crashkernel reservation failed - memory is in use.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

