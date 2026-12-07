Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657109;
	b=hmfmgnYk36P8E10qpFKzpnGGwHLrUJLZ0gUPICrDXX/kN1omaUTEI/MaLKF+wNXnH2IB
	 VGHYn1AY5Z3gWQTEWwidBRqUoX6NbDds0nijL4Oox2yoDg+URFFkYOTTC/YmFpQsX12+V
	 IMayxGYQCGBnvzhinE5EkPw7ousGp0VbHhaCcGqlc/zeMcQM4pXfBGlFsTtmdS8D9VwtJ
	 46gm3m6LOdDTPocbhYZHmt1hXrkJdIh8jVoPRd3jIdQAwCTReAjfy3CeL3iyVfUseMbaa
	 1IeV7PsKCMyr4oxO8drIFDF/T6zMcXQBcNkEAqT4vdkDJW7Xuw34BxuhHKvSV4L2U/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
	b=Z65dBR/ZftFFGz9uMbTImYdaNi6z5T5+KFmWbrdacejpn+kGkMY/Gkdk8V/I6DPfZx5P
	 1Q+2BiK75TbrJ0KdTjkZ4jPmga4fx5bgKeovUXY7upF7MGJK0+nZKKFSxwmI0r/UhA63V
	 Xe9DrHSpJxzbOf51ub1kHrGll41eSZqagLXHHyBsBEx5cJ2icQyV+GKRBMhiIr5LGwfJE
	 JcgnNgU5VJnfqDw/j8Usk9JJznimE5BmUX59lLuACo5J9tslvzJf3fLv7c8qdqOelLF9f
	 l9zTgnSJPNQA/T+xGzu5a5z3doEEj5lyMxo45MlBVRhMeufv+wbRtoYf95v4kB5aaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=IZF+QFDI;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD82606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD82606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=IZF+QFDI
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso7247946a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796657107; x=1797261907; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
        b=IZF+QFDIIIKsDEGES6F1lzIumy8AlYyvz2Xql4xN7Zw0JFi4ZdLreOVMlGde5ygy/o
         HNeTS3xlkm/O5p7/aT32ZJ2DrVexLFetA/i34hkfXh1qWwMNlfa48PU/095b2Ozy6EVq
         EGFSL7Rdr9DcmrZDIii+nmUYtRXIFjqNgTdkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657107; x=1797261907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
        b=PKyAjXyVBmBP7z4z9MRQi3T25nHE2Oq2cAKZmx+uf+72wyC6vDtYhmAqNbcLiMlzxo
         wkDyWGueW3+vVZWSvkw8w4k5w0iaeMnvSMwqokzzkaL+OwIiD+seLsbocb0gOix6LZhb
         CEEMVWAViZS0I0D2vYYpLdmqUhDlV/GjmF4GW+z2wAIauUsk50NGRUMI+WekViQPahDH
         UyAhidp35Dj/RRrV0oknGdzi8wHR+LCZnXNHtdKg146sCYIaYkjIMtBAF1Bcc/QFiOIR
         fyS4KaHeVozv7ElAn7s5onfQmGPH5wVGlEgIjkrYv6F78Cy24sv455mQWYCJJ/baCKi7
         mXRQ==
X-Gm-Message-State: AB4q+uH23Q2Xe7XjNR92m4r4SGDFVql7rDu1ZOsdqtqU64g4VasdRyDm
	djlEOnR6w3ykuYFCoexmjzzJSqn6Iq21DgwGmjeSxCeF7v827HIccRD8ePw8PH2J3D3Wzcn77nQ
	DhYtebaY=
X-Gm-Gg: AZFdTZcN0yO4CYti4iTkgWU317kc6qlskCtPcnAyGJKS3OwjNG4VtptRdwtnNsEPeqA
	nPc7TwdzM+WSRYvNhRHUH/bHgTGDepn1Jx44YD5rKYqewmgkwzkfur76+6k9yB1JOHzf8IiPE9v
	pul+a3Myg3HEJCXCGbgmQk/XggS/6QhXx7wssh5HjONkz/Gq5lz4OF4Zbnag3+zKc3nrI0qDiPm
	Wsm4ZpcbnZxJVv1hsURYpRb2ffgAtt65lxDY0Gxfh/b769/W5h4SAAIgHPAK66rd6n0KNNluysI
	vh5Uv1YrLsR9FhpTweb3sLotNA3y+fbf7umsj42jJ4zy+PXIZ1Ijhzeq1OP4fG8vxFWy8pZMIxs
	ctd/ejTOS8tV4zBMJp6sjg03k1PYBEaIUzAfoX9QNorRzTcEEFI8+nYyl3lq1/o1GkfALHNricl
	5/j4uRcJeJp1vgHtyxSrSJLQqpULj2lO9gcaA5tmt0inlrhMJvAv73q/sB+WNkdh6FIt/tHoiTS
	ety2L4gpJS+B4OtkcY/uqKmwi6QXqy4/HXMCH+B/oI0MUJ6/w3wmJfUah4fLP+R32YM8lWyL5d2
	+LL2jWqCRxS7Zb1CMcw6e+jznPEqOm9mEeYFXpSKhc2bG8/85IG778UdqdvZNLHtKv+w9NjhztO
	iAQ==
X-Received: by 2002:a05:6402:4598:b0:6b3:d0a0:39c9 with SMTP id 4fb4d7f45d1cf-6bcc0c2ae92mr5883307a12.6.1796657106978;
        Mon, 07 Dec 2026 07:25:06 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc018ba0sm3210976a12.36.2026.12.07.07.25.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:25:06 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so5225776a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:25:05 -0800 (PST)
X-Received: by 2002:a05:6402:24a2:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6bcc04e33f1mr6581243a12.1.1796657105598; Mon, 07 Dec 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207151400.91251-1-jiangshanlai@gmail.com> <20261207151400.91251-2-jiangshanlai@gmail.com>
In-Reply-To: <20261207151400.91251-2-jiangshanlai@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 07:24:49 -0800
X-Gmail-Original-Message-ID: <CAHk-=wit5VjmspAG3LF5GVnUd1uPnsir=OYUB=Rz68iY_ysO_A@mail.gmail.com>
X-Gm-Features: Aa3M54oeSCunL4OG8PM2v6fNuUZyis3CjZYJyrmWxXWxbksGtEnNxHEKnGBwbtg
Message-ID: <CAHk-=wit5VjmspAG3LF5GVnUd1uPnsir=OYUB=Rz68iY_ysO_A@mail.gmail.com>
Subject: Re: [PATCH 1/2] userfaultfd: remove the unused waken flag
To: Lai Jiangshan <jiangshanlai@gmail.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshan.ljs@antgroup.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 07:14, Lai Jiangshan <jiangshanlai@gmail.com> wrote:
>
> From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
>
> Commit f9bf352224d7 ("userfaultfd: simplify fault handling") removed
> the loop that checked waken to decide whether to sleep again.
> handle_userfault() now schedules at most once and returns VM_FAULT_RETRY
> so the caller can recheck the fault.
>
> That left only the initialization and the store in the wake function.
> Remove the flag, both stores and the comment about ordering the store
> before the wakeup.

Ack. Obviously true.

Applied directly, since I did that original commit that didn't remove
the now dead boolean.

             Linus
