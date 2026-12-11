Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952822;
	b=sgk6e7vVkyJB3DheF3v5k72WajHhTX62Z7F9C1pN2pMs4uLvOPRsi0KThInjHzZKxeoZ
	 6YP/2ZoOGtgPsDt8hkVVOLAWGh0Fcpf6Phhh62ov040B80I6h1BABS3T+oLILlzBQGrtL
	 gppZTXGLS2NZTE2uRpclULQMC7/dCgWVCJ49bVMR9T+4U7Sqf/fyZ3H5kIQYKePxRDGD/
	 BXBq9skQ44h9qm2NSjIliRDnPOl6LofMyh/ppu6Ts7NcCLGx5ujTxXI6E1+CJC/iGeSxN
	 tNmBsw+3oGrmHOC6M5n6qwblEnAm6v5FANyGpN/rif+MWBC0ytdVkcw/jmHtR4BLItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
	b=MRsjeLCxq7TX+7ItilChQatypgQtlEJ86xNbu2GvZDbKvNWanmydCWZG1j3QHtj9RVk4
	 51sYRQFyDCv8GBgiQovjTylmCOi7X+FJhdbJ/5x1jyUK5psZYOe11vG/yOqoqRCDBVNP8
	 YZKedCQW3ceBVPayQK9lS1ICBwNl+GwRuP3oYIAnRj0lME2b+G+zFCRLT+eJmMSQcFo4x
	 cBp2+WavuoClY83nAU3RKZTWbePt9gTdKZKgSUnjIAwzkSSmQqgChUsST8PmZci4mLCne
	 lT8xnJF+xLfvdmMVkDm3SSTNpv+EpShl6sxFevHXp04Q+QQtVx/s4DiMVzpfsJfgv7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2310F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2310F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso464641eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952821; x=1797557621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=gVwfyV759yjniNvE8EpawJkwFJnTvdLUJnFdEKWN9HFrKlLWScuTxBBm87sD9w6DYZ
         dHEgoGzNx2VR3OR/7NeKaEDVUEPJFDDEkRhMJSndbZ04uEz5rrPb8KIrpQUNynMhI5Hb
         D7+FLtPEFk9sU5XenyuWGS65sZjSxVa/TzFVKBJ7llmhNTvCnK1/c8HbJGa+aSoWc/gH
         llVNXuGizMfReZMm2x8iZ76sqwrOtNrGnSGOJ3Z/HbWIUGZV7MeIMWs+R6sc6lRaPIsd
         NUt+ZhZqChygdpNFu3PT2JhZyvrtZdxyjcQPmYQmNtV7iRC3+hg/CLaoPgPu4lRjnYTT
         BtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952821; x=1797557621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=HlH8hZdybEMVHO6z5Lhx7GAm6uyWnAVlds2hwFOoKRMJ7TvMMo8PF5bNxjjuwlLwfp
         bWzgfc/S6vS+mto17cP1S/tfjiYsxRzXrRX2yOLFypxLpE8nKIm31RxYNfoPbOYNW3yD
         mNwahv4YeFKoDv7fo8rjcK1dBribgOHZVJh/JoKiYHjM6Ms5yhDXn4myc3LN78cKtdP7
         arihYMIaG8cJm6iVHKX5V4sLd+ljpapVlYdwDe33rqbmbm4gJSCgaoeopHPuugNV+LmE
         i6stkuhLh7B37cihrL5YLOuUY1KkvyVRRLpG4+1y5cYLc5VRwJ7Qna0lXXzNRmMVHvQa
         /SLg==
X-Forwarded-Encrypted: i=1; AL+hErEJ+W4/DTdyQgxFqIgNdJhueDVzAhexR368xx8hMhXY/sYbdueYHQ8HL3VL9mGO13hgNVGpgWH7ANTsSos=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RhOx+ptK8wc7MsRgPeha+E3CwT/samicfta17diSIQ118Pi/F
	W03Q8CGFhXHjv9uy6HPWatycYXDlxeIooWnd9cVk5MyU8ejAxjVIgWffSwGLctveKO0I1uK0vvD
	nc2lXfaoajF20pA==
X-Received: from oarb10-n1.prod.google.com ([2002:a05:6870:c04a:10b0:494:a4d4:8e0b])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:e90e:0:b0:6f5:a96d:cbb with SMTP id 006d021491bc7-71c4cf2f912mr857988eaf.45.1796952820732;
 Thu, 10 Dec 2026 17:33:40 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:13 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-11-wusamuel@google.com>
Subject: [PATCH v5 1/8] Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC
 range 0x10-0x11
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
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

