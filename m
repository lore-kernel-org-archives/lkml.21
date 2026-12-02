Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170521;
	b=y19XWp3hOMmaiWX4nFrHCsrAoWLTUdqctFhEUvZcUMKWaVBk9Plyo74FbjBP/osVW74r
	 GucEnhB3vX8InKaLgKHILOm/lWkvNCffYpYoX08QnQrj5KAFcCOnNvamlpoX+d0Cwnbk+
	 QDSlbKmFDmgo43hc9fm9YjAagcPrj8pIFzVeYe7xLjFxe0pJOe7aVsFGCFn+Jn2kqI6ix
	 tUBRADHQapinhIgA9kNHV9BKaSRoKvH9si9pYyG8ChhbA2cWBxF43+VP0faG7V1lLO23F
	 jPkhqJd11GnlkqUzadlKM+/pftqVykzTx+R1Rv767rGaPFVh2s8snrR11ejnyPmFwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
	b=jr9LMbOaEKqC4NZc7wW5UdVaCS7dQpOj3NnYSHChXbyiK1SpXlUtsrQ5bxg9FQl1uivl
	 MDVmYCapNEga/p019o0MPrbpk0kNTun3XT59+ItTcWMa87NgnDmOw+hTCGRpvhRAJp6gd
	 Ywt4gMlA0E3OBAZLk0HURVj/kdFcJ/yVd5J4//hWdgNQGE5yzeoXDcTuk9c8LNxclKgro
	 aMdqzeCJg2TyhhlKtq3T4PhskpAofSW0WytbTv+8x1/oof7czDGVRV1cH1mLEl04x/Ino
	 5bRvLHx+UgLyIiIHIjToD5Ka95B2DxQdLjB7bKnkPszZOC1JGvJzDfOblbZzSLb1uww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042DE606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so8041759eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170520; x=1796775320; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=TiS643o0viupSzlpv2a/WDFWg9JeTox2viSWaCLwvuynWPiiGDW19A3VajU0I0FUCG
         hrREgQqYwUEK7SpewI2XiUTLSWbn9HpWdmctCnxstm3eLjC+9UjV6Ixzp6TrFZWUPJWW
         GCxgk8m2/5+gW7DgR4ADRAycyS61RXUbUQ4n4fbs0aHH9ReQ1PvFD08+t/3EcS16S+Sc
         88mJWTneXz5OvYZGNspx72GUumX6En8NBcUdf23TQH2MPM0TjPIEidN9ob10NK/bVjr8
         9sODO/oZ5K1IWJD6NESvos49gJcJqAR9HSaTdC8Vt0efyNp2fpbqHJk2olyoF2yM01jJ
         zxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170520; x=1796775320;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=GM56qALiDODiZkg4fgDewOp+VB89nDGp0043qD6uOGMwT7lCJ+v2gglxrgnCJKxF+L
         CYxu1rE2ZYqvI5w8sLGimEuAnRliS58A8Pw+Y7w1N+HLvAnGaOxRhT7vhe2o5woKLOFp
         +8dWOHXuFZa+BZ5TscOMvQ8i9L1FVG9jKqSzZSML3Sk3m/Jhe4StI3oGPQi+rOENtLBW
         VszeNXOKCVm6Kam8jDSpdxWYU6C88KToUtfRg5YmfGpFO3HGN9FhRkTlNpBsClfTeinT
         7/8TeZdEz/zLQyAEA8eFrDQlr8QdoSG8ykhsE+QOOYENilkF5agP+R98XA5+rKGR/IFx
         NS+w==
X-Forwarded-Encrypted: i=1; AL+hErGsin/EHtC9faxaIOkVSgTpixL7jh9Zw35/AzUgjnEyCa/8BYV60sSxix8cZhQEwCVmt4G6nnIWZvX4i94=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pBg4cv8DDZO8j1FjM/HIEH4oSl2dP+7XmL45T0OrVT1GG5OWA
	aBVwtsfLsXt0w88ynRye2fK7HoY2EExUxPVx/Si0L0gmSa80sPHRtpDTefittjGZSClAekLoqvA
	IpTrQOgeaoV+5iw==
X-Received: from dlar3.prod.google.com ([2002:a05:701b:21c3:b0:1b5:5c81:f3f7])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr51221293c88.4.1796170519327;
 Tue, 01 Dec 2026 16:15:19 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:42 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-13-wusamuel@google.com>
Subject: [PATCH bpf-next v4 01/10] Documentation: ioctl-number: Add
 PROCFS_IOCTL_MAGIC range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.911.g883d8bcb20-goog

