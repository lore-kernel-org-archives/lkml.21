Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299044;
	b=kvyVjR1ml1W0AFxa24lA5P36VhBnhLLMCL6u4klXi9gnGMmTyylA7o1cOTYxfZ9GL1qA
	 d1xGg6dVMIH1065vMbMZ5Wri26hngboFOfcevbb11cdrFQItNIHGNl2fTaisgYbVw+kcy
	 MdkpVkcEGvK6apFG2YOsXYgEcD1zvPrrRVzFDtPwuiPm4kWPf7vaZ9YRLF7KldJNuRfjY
	 URxdabWSIGv+ZgfIot15veTyF4Q5nocXH6CBB5kMHmegLkAs+t98bB98U0TLIEwtyxNqN
	 +UVDb9I3oApfDEIDiQe/O4YMl715ArPF4w0xUCt7UNZp1sAx1Ssc1c0BQQxy3u4eRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299044;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q8x8I6uGs9BwdOhRRK9Fjb5fnUJyTAQUWigsYowOnYg=;
	b=4qobBR1TFPX66V/SPX3iEu1eKlSxsa62Wm+tm4GaEmSFVhYxk1Qhq2CyTpyS/pJI0ZD3
	 RF+NIk74FXJG5ipN+G9Cy30Vxk1bLSoCGCJGNdvG/gtZN8au30ifgLhUrOBX8ZmmgHwaI
	 JHnFLRNalEa58rTcfWwxDOXd6QLezzBZozjBsK+Y231mz6LSj8CBTzeMGgE2740eYtUAw
	 fWvGkD6qnxEPeOGk5nrsYUtDaVkvnJrZsu4SZ81i1mkrWbFVL+g4yd+lZVuyvapBEL+QC
	 JsCJachAX4wamrbINjyaWn6/zhotyXXLOMadbuZUk61r/egR5qeZMb53HU51XQuUGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FJ9jpTVW;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E978A606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E978A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FJ9jpTVW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZuoAeHS/epkgrZuhPoU66Rf4QYPEGXKFL3EI2jvVZFw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796299037; v=1; x=1796903837;
 b=FJ9jpTVWth2S8FleTEvQKoO+OJ16iCW8yWylJFdPq4/o8D6sCUBSzdQNttnbDm0BHgyYFG5w
 6CzRiRrn/qd0ZCnW4tCsdyWnKPj8lOVkKvwt+c+dVV9V8YRcSyZKxTP7Ttp3Yi50WtsvM3rnjY5
 qd9bNLiQYE8HUKkO2fZEZErjp/IZPxj3l2kcsIhCncmkeOK8z0oH+LDLUzq4pL+seF5tRufphrx
 sajWctKaFURC3FAhs7h6X3cbmq9W58z78ExGZ7pMaP4vnSrGddW9r8FXwJFE1MVj7OF0EXKMQOy
 j+ZM47oAckPkurUwk9lF8q/Wl0llqXUnkRhQTPvmxPsBA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a617678b610b8471;
	Thu, 03 Dec 2026 11:57:17 +0000
X-Mizu-Trace-ID: a617678b610b8471
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:57:08 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] docs/zh_TW: process: add changes.rst translation
Message-ID: <axFZFGnwkLA1cpC5@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <20261123110637.172045-6-chenyou910331@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123110637.172045-6-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:06:28PM +0800, Chen-Yu Yeh wrote:
> Translate Documentation/process/changes.rst into Traditional Chinese
> from the current English text, including the minimum version table
> (Clang/LLVM 17.0.1, Rust 1.85.0, bindgen 0.71.1, pahole 1.26) and the
> GNU AWK, mkimage and rustdoc sections.  There is no zh_CN translation
> of this file to consult.
> 
> List the new file in the toctree of process/index.rst, before
> programming-language as in the English index, and drop it from the
> TODOList.
> 
> update to commit fd5425b67355 ("docs, resolve_btfids: Document kfunc
> BTF annotation emission")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> ---
>  .../translations/zh_TW/process/changes.rst    | 530 ++++++++++++++++++
>  .../translations/zh_TW/process/index.rst      |   2 +-
>  2 files changed, 531 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_TW/process/changes.rst

[...]

> +取得更新的軟體
> +==============
> +
> +核心編譯
> +********
> +
> +gcc
> +---
> +
> +- <ftp://ftp.gnu.org/gnu/gcc/>
> +
> +Clang/LLVM
> +----------
> +
> +- :ref:`取得 LLVM <getting_llvm>`。

Just use "Getting LLVM" here, IMO.

> +
> +Rust
> +----
> +
> +- Documentation/rust/quick-start.rst。
> +

[...]
