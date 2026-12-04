Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416455;
	b=fAh/8clnHz+AFnv4qqUtOZTYJEWjyMbX5D0eaap8bl1p4Y0sIJh7nAYy6En1OYAj+K5M
	 IipN62IIvWDwuZtovWWFG+eUVu+3UorVG2cWQoTF4K7E/034bm2QCY6gzZ1SM/NNe3aaM
	 52IU9r7SB6xkeH+LtLMH/LNb09mYS2F/7s8aEhZXNHMSU1hrRpFR1fy2CBWGDqIYzjKbI
	 RsXj3/1lneZrGgWOmAyeawPSeo0HYlqUTHP8S6geswDmuVSRei2Agq2vBz3PiYCz7gJBt
	 Yq2zI59905ArMy8Y3zkQy9z4NsBMikc4EeUStj/nB65exQ+LZHugnMv54B8hngcN0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416455;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X843sz6rJqFQJ8SVst8ZKbswVnUAU2mF7LnqGsAEQNk=;
	b=0Wyjj2p1h4RtWXToopvzUw40EdY8GWWCzRL65EjuzZ1gD4PFOWFiPrdDOIVfxdXj0MlE
	 kyXD8pZKEIFOpJ+HAUMq+au4/piS+m1Uo0XfmwdzGTVKTs9if8mFB3cqQYws4XGPn87g+
	 q7u9Ubb/FEf6+/Ulnct70x5GKaMtULzoC830n0bR0dJMokfkUrcboRvZNWl0zd7capHuW
	 4Q80LyGfqEgYcCMIfe3XIgu6A4K+egOHio0zjin1Lrzhs3TsTT7ldgJ6L3xwKTrLZmQzc
	 WFmvjpeHkZ5rr+wV4s5SllGzjB38AHfZ49aKYTcKqSi/3yAqUAQbbhRCV/qcINsYz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsszatWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564DD606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsszatWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3129B1F00A17
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416455;
	bh=X843sz6rJqFQJ8SVst8ZKbswVnUAU2mF7LnqGsAEQNk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UsszatWU00q46qPazA2UYWEosDInMPov3e96JziDE8TIeUu1dX4E7mx0wq5jm+kae
	 G2fScj4iP5vBu0zLtT3uUElub/KIHu8fzdEZ82ej9keimGZ8hNSqpP6Thbqr6UzM1l
	 sNuxdlZRgodp23CRpSkX9yooBCBuLYOXBwcRhEOUR9UufGtKNkI41G/LYkBGJ+R9TW
	 ifaO5qMspcCR/olYeeFK/gsGXRSqgoOLWbLh0UpRXQMkAHf5JBN8DYQ8a3MBZEgSA5
	 cboaqS7qB1oTyM6qlaLaVPraSa+9m0SXIpOrCfz4JXtLk2lWXyGazXcvAuWJLPWPEG
	 pxRfHcyMJfyfA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c08539c827so1128260e87.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:34:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhApd0RtiyV0LiElOftpF65KpesHke28/SmCaA7sKMUpzqsbeS1lYMdnHGeQUawqMPzyUbWxl0xrfJS6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n06T7LCgmQwQmYoA2FkX6aNleHITNLc9Zl70euaONl5j1VJMf
	W4SC2NPnYzBcE4/VxvpNFfLgNXWHiDKvzYstPmmdIA+dBtWU0Af+U7ToKIrQ9Nx18spYuS2evqJ
	UWlQw1b1OzH7vaymqcgBO4z6/vvvlQnE=
X-Received: by 2002:a05:6512:1589:b0:5bf:f40e:b54 with SMTP id
 2adb3069b0e04-5c3861994d8mr765434e87.56.1796416453628; Fri, 04 Dec 2026
 12:34:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-9-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-9-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:34:01 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jz9ZehW9n6=x+7bY5bMuYU6iKa4uk5AwjBcqL0Q-odPg@mail.gmail.com>
X-Gm-Features: Aa3M54pcG3iBmgjDV1MDryF1v6UuuY-QurgnTJhddsv0fud8vsmcTApyNkbJizk
Message-ID: <CAJZ5v0jz9ZehW9n6=x+7bY5bMuYU6iKa4uk5AwjBcqL0Q-odPg@mail.gmail.com>
Subject: Re: [PATCH 08/10] tools/thermal/tmon: Open log file with O_NOFOLLOW
 before validating and truncating
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jacob Pan <jacob.jun.pan@linux.intel.com>, Neil Horman <nhorman@tuxdriver.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:56=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> prepare_logging() opens /var/tmp/tmon.log with fopen(..., "w+") before
> checking lstat() for symlinks or ownership.  Because tmon runs as root
> and fopen("w+") follows symlinks and immediately truncates the target,
> a local attacker can clobber arbitrary files via a symlink in /var/tmp.
>
> Open the log file with open(..., O_RDWR | O_CREAT | O_NOFOLLOW |
> O_CLOEXEC, 0600) without O_TRUNC, validate that the opened descriptor
> refers to a regular file owned by the current user via fstat(), and
> only then call ftruncate() and fdopen().
>
> Fixes: 951fda3d8c64 ("tmon: Check log file for common secuirty issues")
> Closes: https://sashiko.dev/#/bug/linux-d4578ca3-42ad-4e17-b59d-fc6d213bd=
412
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  tools/thermal/tmon/tmon.c | 36 ++++++++++++++++++++++++------------
>  1 file changed, 24 insertions(+), 12 deletions(-)
>
> diff --git a/tools/thermal/tmon/tmon.c b/tools/thermal/tmon/tmon.c
> index 70a2ec50a461..701163b4a08a 100644
> --- a/tools/thermal/tmon/tmon.c
> +++ b/tools/thermal/tmon/tmon.c
> @@ -8,6 +8,7 @@
>   */
>
>  #include <getopt.h>
> +#include <fcntl.h>
>  #include <unistd.h>
>  #include <stdio.h>
>  #include <stdlib.h>
> @@ -130,37 +131,48 @@ static void start_syslog(void)
>
>  static void prepare_logging(void)
>  {
> -       int i;
> +       int i, fd;
>         struct stat logstat;
>
>         if (!logging)
>                 return;
>         /* open local data log file */
> -       tmon_log =3D fopen(TMON_LOG_FILE, "w+");
> -       if (!tmon_log) {
> +       fd =3D open(TMON_LOG_FILE, O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOE=
XEC,
> +                 0600);
> +       if (fd < 0) {
>                 syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_=
FILE);
>                 return;
>         }
>
> -       if (lstat(TMON_LOG_FILE, &logstat) < 0) {
> +       if (fstat(fd, &logstat) < 0) {
>                 syslog(LOG_ERR, "Unable to stat log file %s\n", TMON_LOG_=
FILE);
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +               close(fd);
>                 return;
>         }
>
>         /* The log file must be a regular file owned by us */
> -       if (S_ISLNK(logstat.st_mode)) {
> -               syslog(LOG_ERR, "Log file is a symlink.  Will not log\n")=
;
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +       if (!S_ISREG(logstat.st_mode)) {
> +               syslog(LOG_ERR, "Log file is not a regular file.  Will no=
t log\n");
> +               close(fd);
>                 return;
>         }
>
>         if (logstat.st_uid !=3D getuid()) {
>                 syslog(LOG_ERR, "We don't own the log file.  Not logging\=
n");
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +               close(fd);
> +               return;
> +       }
> +
> +       if (ftruncate(fd, 0) < 0) {
> +               syslog(LOG_ERR, "Unable to truncate log file %s\n", TMON_=
LOG_FILE);
> +               close(fd);
> +               return;
> +       }
> +
> +       tmon_log =3D fdopen(fd, "w+");
> +       if (!tmon_log) {
> +               syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_=
FILE);
> +               close(fd);
>                 return;
>         }
>
> --

Applied as 7.4-rc material, thanks!
