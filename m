Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843448;
	b=NNNbXPbmbW2dKnonm4gJaCU5rPghMkzEsZrCjO8FFdiGFr7o/QfiIjlhzAJ932SRSBNM
	 ulZNJ5aYiDJQQq923D8WPx08Ji++GkiJbW/SKZARROC6tMNurroyLKAoqGsM8jaYfzYiq
	 mIwIeaH+LxMQ2jCvPElNTVjDEq/abC04O86a3TClOuW2+AlgfPeke4c97WeRSB7dqIZoA
	 RsgVjkbUk0I5mKa8y+U1SVAQeWh1YK0dKs4n6iydjNgJq/2z1ej51Dnm4qfQxhJy0BqCs
	 ysPwr/m+gO7F/mAxbByMVjaGKwkipDwrdYZytVafvfW/7+K9boOo7z06gfvX5OcCbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843448;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YqQA94UeZuUtZ7x5pMgGlt6gkfdlBiXLuXODmgbtrcc=;
	b=dBvPlTOlzrHRxLjlp9GwXM4OboiblJWcUcxYjReC5z2P3albXwQcgUGixSVv24H//hLR
	 PbqQ3sbhW/EFcCRAt011AEkpt6E+Hh2v8itOYHpnj53i+1+QLNKUIf8KsDPJz2G75eH2V
	 FdyjvA5CK7EbiaLxrvtkoTSI8C05ei63X46iLFFlJhvEqOYgENYXG6pjcqX4mFSNqkHkV
	 ACgzX2U3/ruXdMpdPDAtmGUzj/YdwvaQH+ewX3+eWAmqOj/6a8WcU/tJMzWxK1DhvNQw5
	 JWaMKVBprxwZh9iR9KITY0aT0oqfreuD/qgGVpXZW002eEjvmFWV2EKfLXVkKTiOb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRJ9EzHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A03606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRJ9EzHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A3E1F000D9;
	Mon, 21 Dec 2026 08:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797843447;
	bh=YqQA94UeZuUtZ7x5pMgGlt6gkfdlBiXLuXODmgbtrcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QRJ9EzHzEZoIDeeG8Sf9KbLQnf0PldmK1MJ6ui/Ciw6Tktc4AGD82emlg4V7NEnm5
	 g7FhOUYYPgTLixK9BpUWqtOEOS/BJcKsmKYOR0Kn0cfRzunidUySDbfhwMwxoVdZTk
	 ujA0QPC1v3au1kjEZYUiOA11FjfMz/fKB1x/Etzw=
Date: Mon, 21 Dec 2026 09:56:51 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Seth Langer <langerseth15@gmail.com>
Cc: saravanak@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] scripts/dev-needs: document interpreter requirements
Message-ID: <2026122150-daily-pencil-793e@gregkh>
References: <20261221060026.34610-1-langerseth15@gmail.com>
 <20261221060026.34610-2-langerseth15@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221060026.34610-2-langerseth15@gmail.com>

On Mon, Dec 21, 2026 at 12:00:25AM -0600, Seth Langer wrote:
> Document why the script intentionally uses sh instead of bash,
> despite relying on non-POSIX shell extensions. This preserves
> compatibility with environments where bash may not be available.
> 
> The script was identified using shellcheck-batch(scbatch) and
> ShellCheck. ChatGPT assisted with locating the previous mailing
> list discussion and preparing the commit message.
> 
> Link: https://lists.openwall.net/linux-kernel/2022/11/09/1429

Always point to lore.kernel.org, not any other site as we have no
control over anything else.

> Signed-off-by: Seth Langer <langerseth15@gmail.com>
> ---
>  scripts/dev-needs.sh | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/scripts/dev-needs.sh b/scripts/dev-needs.sh
> index 454cc304fb44..2707186fb4e5 100755
> --- a/scripts/dev-needs.sh
> +++ b/scripts/dev-needs.sh
> @@ -3,6 +3,10 @@
>  # Copyright (c) 2020, Google LLC. All rights reserved.
>  # Author: Saravana Kannan <saravanak@google.com>
>  
> +# The use of sh instead of bash is intentional. This script
> +# is intended for systems which may not have bash, even though
> +# it isn't strictly POSIX-compliant.

Why not fix that?  What about systems that have sh symlinked to
something else?

What "isn't strictly POSIX-compliant" here?

thanks,

greg k-h
