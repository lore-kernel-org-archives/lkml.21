Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039079;
	b=cdVE0FTU7vLo565WyuH/tdNamvx1U6XYzDFglXsj1K30LdyZIQgtnWPPJGY7bFh5jKjP
	 z1M1rkFTqwUK/iOMGt299SrlPTyv4npGSTPYXdKGg61MzjfqpESKIc+EZgozj4VO8RRk0
	 tMjxWgV3CYpaFMGQa3RIC/t5wHgkxayyQERs6TPRdKyiLcxChdLIER/A6hlUGLuibIQrf
	 JIJQlFldwCiQOk3SxvmYjMNdROaubmsb3RBmddyir8dyNL8Cqs0kzpcf2FQS5JcQtvWB6
	 thgw/Qq5tk1BWwHpkMBDG7y2DtC9tF1IImbnjQ0rln6ghf7TtTY6GNmvQumawKRjmDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
	b=shYCULwFLLVJdSO3K5qBXHlmDrNi97N8ESe2qXLVlZZGKb703I9K+BB6VP5hxeZEpfuz
	 LM/d2GjJDALU2/jNHAQ/rHALB3MwljgWGPliH10MiofcO+StcjcE6PaySLmUGQnOicLEW
	 F3f9R0dqSHro6inB3XY66fB3sjdC7opE8c7EYC+wEGeB2HQEDbHqL7cMmc1M4vL1/aVww
	 jlUTmTbFakRrnkCjKVCR8993SRqfXgsTbBfn1BT9TpyMJm4vxIYOUNOQA2G00GSO1f1Bt
	 /2vrCGWwMLfNiC1SVZSPxzH9ullcrQvWcZ7Dyo6pna7N2rJg143/go0P2ZEEkJuQJJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5wHzrQ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F355606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F355606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5wHzrQ1
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b91030a189so17256027b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798039078; cv=none;
        d=google.com; s=arc-20260327;
        b=OhN19Ku5Y3yhpJlSpo06jJxWlnBkSgswVQWmDfAxdIr6zBfYIw2xkwBhJCyB2TdDR8
         BKOgGdwRZG2w/TH8Y3fm9cWyNpTaSf7Tq4MBxZyIIA+cb8T0I5G9R49OOt+C0Oyp2sOj
         X5OZGLaQH412EjFXyOo0NRkvISChlcrbACc6pIxYEwXAKK2MS9AlNlW6CUepZpS1tjMi
         ldpKOVkLolx/au+g2beKbRn51P/5W1f6Jr7ynR0sus8nBmUl7X1Ugk2GGRhZ065uzkIG
         JruwZrGLmMVUDyhDTXKVFh1Sesg4akqZ6+i4OQ6FY/kVQcg/hrXuPF3BIhb5JwRMfhJ5
         wyRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        fh=EKogTOVjySB7ZOkcfaV6KUNYcpv5FmI+xLl8S8UwxgQ=;
        b=PX/SDcHshKUIhgG+UIz+0j6rYampPJyy0lxAgpU3WTNwmMVNCr5BzbAMvQQRuPeDOD
         7v5q8WX8d5c6VzoyWCCcpQaU54LzxzwuW3+Tvme5Stb29ulnViaT1sUwm1tbElqNhMFo
         PGz652km5qUEharLtUgaoh2rUO/OhsU8l6DpfdB8g0WAFYW9jMjg4HquYZtkDDWffbhP
         XKEzcGRJRVGtx0sO7HkjthnoUGobdoNBKdrhJN3lANE7rZFhzKcTb0ZM7j+nziEhXNL8
         ziwm26OLBV41SZcFmePxdSACR4nO3C+2pgV1JAg1K8VmPg15/sTF5H+CFSbYQwbFs094
         mryg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798039078; x=1798643878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        b=T5wHzrQ1WsfUkRe0PpoacWOcjLtkyLbdAz+1xE+PKY1OVNEMcFiM3+5P1K+RmIGv6i
         36VazX6w6IZTn2VJ/ZCpQsxYmPLALzFzlOs7vtYcI7Mp4lhy4VWwt5rSVTd3ZKHLPt5C
         AFPdKAyHgCSTjEACc10s6Xn0f36SniUvopKVb9jhWTVnSVucyALp/oITTrBbuoA77V7D
         SyNlEVF9dHMBiZKz6qlZGq4byr5zI9uvBKxjBruIFnpHJRBqOQAWdzUFJZ2Wco7FTC4K
         FAqbeZigatK5wxVV99/PgLeWwmJjE45sp8SZRrFP6U+jcv8BXBO0LuaFw9Q8e++B7cS6
         7M8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039078; x=1798643878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2bAKkitKcuLvWKjTIO4bW3UTL4OdIgfhPWNrvMVl8Y=;
        b=o6dM/lE95fybYFP2m1TGxOl9IVJhQ5XcuDvlc0nCp46h9j+AaUWHEHoWglyAUF3B0M
         UTNNpoPjrchVIR+rUNxS+FDqIqVpRMTbMF5XbF0ows6QGYmDnCeVk+4OC8AJccpVhO/p
         IDv1ZTcdqDTPvVPrj8wCvKJ++OsPDyaBgPxu4tNEVwVMzRqtA3Bd9AeP9NEX6dcOZNcU
         XvSxkLj5GvOKilHVUoHz+clTvQWuAr9gEKJWLeKPI+NZN0St71j9aI8zWDZ/xHv9pASM
         zX6VTY7MmFfpgcqKp0snOIRJVhYCeEF6fa4TJMQg1s/9SLbTLH55piKhfb9yYSiVk/C8
         AhQg==
X-Forwarded-Encrypted: i=1; AL+hErFsqpC18lxZAV38B2qfPXpsxQfAE7KBeu3f8Ltj0ghUeYblfqciyYGOcIipUGSlQTqZakDhw+dlEXFoT+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdd42TVwf416gshvV1SWHc5jn2ra5n03RsbHpgwLmyEApLeIkq
	/3qN2C4WNEPwzAL6B+9ojn50ERA3ZOd17phD6iCohrlfYuF5P7en0OxNWq/XXBh8PeBKqq2jzmz
	RZ+vc+yTgXVm7gcL0tQ3J4VE2V0xYLyDMhwehiMqPDQ==
X-Gm-Gg: AZFdTZfoWcEEKsRsl9KmfEX7ZWhNvtdA4DmQT+ROsB3UmqAn2lAP+tPGXUCsDFZ8jwN
	YBdV9c1bC1JT0iKF6eQyfIKGSqiWRiqwOTFjhDWxnjQIPfe07AooY4hGHtoJRaMazzkQEact4/5
	E3Vho/M8RJxestNXs0q0jeFnRW8fFuWet+SWJlE059+sBwBekhTm8zWLHiNqd8P3x44c655x+ug
	mgn1ySYfFgSpo/CQQexjispJ+js44sDY4rmc7PDjj0F1jRA9TKwazRKnEIv3RnF+J1zUufna9IM
	H3lHPCPZbbaa2Prb86xKi1Y4VS8MQueXUmIOZqeOjJ/R3PBz6T6WNsT9jj7nnzsqosDwWSIwC4A
	m6hzBcRW2CNlRoRbRDGXDN3Iu8vb7nOb+AQwcd5uSeq2gZby/zHwmUdSbig==
X-Received: by 2002:a05:690c:c191:b0:8b9:14bb:fc2f with SMTP id
 00721157ae682-8b919261bffmr18033307b3.32.1798039078037; Wed, 23 Dec 2026
 07:17:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179790647555.33736.13837188157915614869@gmail.com> <179802600280.3646083.1912140611308737449.b4-review@b4>
In-Reply-To: <179802600280.3646083.1912140611308737449.b4-review@b4>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Wed, 23 Dec 2026 23:17:42 +0800
X-Gm-Features: Aa3M54oybC_YUvo9aqxD0ozDDLldQAThmq4HUTcG5q75XsBw5PG8fq40WlOBLMY
Message-ID: <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jori,

Thanks for the review.

On Wed, Dec 23, 2026, Jori Koolstra wrote:
> This feels really theoretical, the umask would normally be set so that
> the directory is readable for others, even if it was created as root.
> How did you run into this? Otherwise, no need to complicate the script
> for theoretical situations.

Fair point -- I spotted this by inspecting run_kselftest.sh alongside
runner.sh (which already checks for missing test files) rather than
hitting it in a real deployment.

If maintainers feel this case is too unlikely to warrant the extra
logic in run_kselftest.sh, I'm happy to drop the patch.

> > OpenAI Codex helped investigate this runner failure, implement the
> > fix, draft the changelog and verify the revision against review feedbac=
k.
>
> This is part of a cover letter, don't inline this into a commit message.

Understood, thanks for pointing that out. If a v3 is wanted, I'll move
that note below the --- line (and keep it out of commit messages in
future patches).

Thanks,
Taiqi


On Wed, Dec 23, 2026 at 7:40=E2=80=AFPM Jori Koolstra (CIQ) <jkoolstra@xs4a=
ll.nl> wrote:
>
> > If cd fails, run_kselftest.sh skips run_many() for the collection.
> > None of its tests record a failure, so the runner can return success
> > without running a single test.
> >
> > For example, run ./run_kselftest.sh -c size as an unprivileged user
> > in a readable installation owned by root. With mode 0755 on the size
> > directory, get_size passes. Change just that directory to 0700 and
> > repeat the command. Without removing any files, cd now fails but the
> > runner prints a plan of 1..1, reports no results and exits with status =
0.
>
> This feels really theoretical, the umask would normally be set so that
> the directory is readable for others, even if it was created as root.
> How did you run into this? Otherwise, no need to complicate the script
> for theoretical situations.
>
> >
> > Report a failure for each selected test, as runner.sh does for a
> > missing test file. Distinguish a missing directory from one that cannot
> > be entered and continue with the next collection. This keeps the KTAP
> > results in sync with the plan and honors --no-error-on-fail.
> >
> > Tested with dash and bash, including dry runs, filters, mixed
> > collections and the installed kselftest_harness and size tests.
> >
> > OpenAI Codex helped investigate this runner failure, implement the
> > fix, draft the changelog and verify the revision against review feedbac=
k.
>
> This is part of a cover letter, don't inline this into a commit message.
>
> Thanks,
> Jori.
>
> --
> Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
