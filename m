Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418945;
	b=hcWRvQ3+6mMEzHVXghZEdE67q7TcOD5W8dYeIRa6EHWY0zbdNaS2YUr1TA2Cqmz/IKQS
	 VnSKrw41OhfITqS7Grjd6/rGcb2zy1ZJY+D0EXMNR9bCKf1JOKeYhME2+Xc/C2w4kWPjE
	 oe2bhf5CGy7tClucVl5g2nfr+E9mDfMzrVRPXuvFSN/kok8xQaBvikEoyR0zw7l/aMaq6
	 3etd6JoSh/1L3tokKl405WQrMGyA6QGpV4Ke8nufAm4MScZzfbult/jjtFERELv0BSt39
	 ccbcReAGDy7SmmY4Yhz9GugW5ReNWb32i7p4qDiW+7wUix4DUZX2DBaSoKs/7zmXK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
	b=kffWjCQTQAcwHZcBCaeOSCMH9niDajb3YglPaMn7nIb9C75I8jLci5ImjzKrT9Ry4trH
	 bZge/eHGYjQxz+J5yYefD1mwzZZFPo2yiMfcRf+BpU2rny/li+ab1F14bXPIm+HL8CS0T
	 UDOrUI89Vh4M2+0rCoj9ZinTpPQmc+UdufFSzVnpzjScD3IUm2PPh09Xyq8wHwlWSCeka
	 LfmCjwTzzZpEcwWrG9IuYDQ1l7g3ti4CYiwEeqj90rlUcvZZX29OgnHAN+xmAP4fN5HbO
	 jqipFtu0ra74ypZ4wiTFD/YTh3h4AnIfBEutW4p3pjUtMONdyq6DbIXZf4xYJ8x9xCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqfLfOw;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67397606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67397606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqfLfOw
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce13249fff8so1127761a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418945; x=1798023745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
        b=QIqfLfOw180our3zdMIWJg/Fb18xtwViyKqh5cmX3YWmRAure/BZVPkJdkvK7eCAbj
         FDqaxcadWSmeMikmNoUemHhc/MxqWqiRUN+vL46ltLUeqp0apdxkgpCRhlpgf7P1R+pZ
         aXpkTmEtGlR+oG3owvqWhsRHjEvyfaFIBiWax29rZK1Zyu2QqZjzwHA85ReMKiX29W1z
         2XwJLQVMD3Dh20wk+tfzeuSD/YoQlbD/sV33bJw+82IgS44B8aAHQ1Qiych8o659ywn1
         8QOhRd+ZOSyA6q/Ejc0Lreq2SQewY6M6/mw4GoxjGuSqUCIRku8HXc1UffgX7LTRhLIN
         +vgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418945; x=1798023745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
        b=L89p/3dqo4HH7GF65FcRELyd8aPo/QZI/vCtgRIkvXUSzFL21RogitWE84ns1gpjBd
         ys/myKzDzp8j9Ei23tcZvhAQhjWoj8a6remsSSs7Aiu3o6We96kJCpGQuBo8eDybGVA/
         R+0Sfwf0QKQIc4ZvGg3eXRG5rHioDlsysGU7igvgFWO498cc5sQ25hU2WUVXE3tLtJqz
         JL77qId5mgsb5IXcs0znazkoPUMSOwjro/ueNkr9wgNKNqAanaUYVZFoVwuGO/rpYcSC
         0If/Z378ilqEutydHuzL4Ce50iBF3i6D+yZ8/FX9xwS7adk61dxtN5t/vxb2IhwdcwJi
         9pmg==
X-Forwarded-Encrypted: i=1; AL+hErG4vdmVVONVDJXvs8micYFGOVByz/Q9qK3vJlWWafTvE1cv0r4elV4yWzzlouJcEV680IBP0323QREiCy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwhwghts4jHow5Dap4z7n2Aa3Frs35M5WuqlGKeBh07gOHxPW0
	K41Bx/DSHrxxeNMnOWQsZZcvXiAtK9V2psCu87AG/G5WBD94nZAYW4IU
X-Gm-Gg: AZFdTZfHNJSwxIA7cwB2Uvg5viVk6oyXUHhzsR7+o9mSZrjAeQnKv8imncVNdkkRicz
	qdfXMRYo+5WAbrbPb60iZtFSm4e1F6u9PLVoZ92ftpKcyU2A7delOKB2TL9tnd++hRGpxSnezya
	TKxziLiFrGExxZGICJOUruIQZi7BKrNFTDowHihU9IwNvnEyBMIac/bbPbQ9Lvc8PThTyvpcLCc
	R0Jea0Ib8zpCr7TV5zx0CgwwlpEkfPJmW9l7XBuMsyDCOSoyYqBIznxvvbVBdozsjOTeAtSCdOz
	pu8tpfMhjk/s9f2DjA4kSq80qKYkrgm9EOy8PwGDlPe+Fc/p4J+F0NxcB1da1araLPTmLakDknz
	sP4aug8hImWu6yF3RgXpVZ0ZvPyACtk1urBkMkWjjB3PWACQy3jbJkMHpBz5q0lxH1qJVTB0ABs
	Rem13bkM4RCvIoYirmGs6sLpLDXUAvwnHuwbJ3m5CB34SJUjlI1ur6AwcUXzAvg2C0iSpjmI7EK
	+ur/yIrQHA14qYzs03X5E1k4A9ZARvrA8MHpZdUQBvMMTMDYlpqGPvJ6L7ZHeqFIS4CXp+Q0H6i
	pooOOxo0FF8MyvUtY3QbO/LlM8MksxpVv7XlXPCq1mvymg4dQHImKCLwJ6iWyuB1XIzMcT1IEJ8
	qHBl8x9fQcjXgJVuI9S/9GKjA48k7C2vciVaZxSS49f3XZujoSaU5KbOuxC1K47H7X8XQxiA9wv
	sIef1IvOqhwNoiEcqchzg=
X-Received: by 2002:a05:6a20:7f93:b0:41d:3694:c45e with SMTP id adf61e73a8af0-42863fd2870mr1339600637.22.1797418944419;
        Wed, 16 Dec 2026 03:02:24 -0800 (PST)
Received: from localhost ([2401:4900:c42f:4226:7024:185d:b2ef:c148])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm2517458a12.2.2026.12.16.03.02.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 03:02:23 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/jobserver-exec: don't write bytecode into the source tree
Date: Wed, 16 Dec 2026 16:32:16 +0530
Message-ID: <20261216110216.30177-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

jobserver-exec imports its JobserverExec class from tools/lib/python,
so each run makes Python write tools/lib/python/__pycache__/ into the
source tree, also for out-of-tree (O=) builds.

Since commit 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if
available"), that happens in every build that compresses the kernel
image with gzip on a machine with pigz installed. The Clang LTO
initcall rule and the devicetree binding style check run the script
as well.

Kbuild already runs kernel-doc with PYTHONDONTWRITEBYTECODE=1. Set
sys.dont_write_bytecode in the script before the import instead, so
that one line covers all of its callers.

Fixes: fce6df7e7384 ("scripts/jobserver-exec: move its class to the lib directory")
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
Found while running a clean-tree check in a kbuild benchmark on GitHub's
runners, which have pigz installed. The benchmark is an experiment with
precompiled headers (https://github.com/adios-404/linux-prelude); I plan
to send it as an RFC after the merge window.

Tested on v7.4-rc7 with GCC 15.2: an x86_64 allnoconfig O= build with a
pigz stand-in (a wrapper around gzip) in PATH leaves
tools/lib/python/__pycache__/ in the source tree without this patch, and
a clean tree with it. jobserver-exec still sets PARALLELISM under
make -j4 and still passes on the child's exit status.

 scripts/jobserver-exec | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/jobserver-exec b/scripts/jobserver-exec
index 89119acb1..96e02b258 100755
--- a/scripts/jobserver-exec
+++ b/scripts/jobserver-exec
@@ -18,6 +18,8 @@ LIB_DIR = "../tools/lib/python"
 SRC_DIR = os.path.dirname(os.path.realpath(__file__))
 
 sys.path.insert(0, os.path.join(SRC_DIR, LIB_DIR))
+# Keep the import below from writing __pycache__ into the source tree
+sys.dont_write_bytecode = True
 
 from jobserver import JobserverExec                  # pylint: disable=C0415
 
-- 
2.53.0

