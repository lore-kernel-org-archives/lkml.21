Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228937;
	b=IVzSh0iL0ix3yiwkAFEjfuRQ7cDO8qlHK7a8yE+r6jtBJ8mQJEUnQf3yykZs+SK/041Z
	 HrefYMo4YesXKGZFe+1rOyfUbPv3/etOrw0tZj0ZdIu8K5qUakjyQg4lxGS3wDRQFjqWh
	 +8lAa4Zf4NTWjW19oq3gaKYPJZwsnxJ9UHkdroF8E/6Va5p/eEjEo0JdG1NyztsYYXV/D
	 bizszkT8WOFayGvOij1tT6DCI+jQLlrfh8mn6AxS6E9a/cBOxmOSJLgS5joSB8pVpnxK9
	 Ec7lqNHTfbIKmamEG3ANo0E5GXcA9qsjFjqx/iekRVEXJprs4PaK1A/naf09RrgSpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
	b=YL2siMPP5JQW1VYU0y2salDhlbHYDi3kiP7B2kYa0JoendWVV+lpsgR/EwQ5OPJ7K1RH
	 wPGBI2eyDHRWugLEdIuAKqwfaaunprwocLhmtU3UenY8tC/+RvSmkU/l1d2lz1heF2TWt
	 0/igwyL8Uxgt25GX7DfeTk4i26GvNihBueMp5EMfACytNTZT8Rjk1SiHS5gxuHv9FOdNU
	 IgZOQVVHuTLmiBj5tIydmOuyBHdic/tBQ36MCWsQijm09VoffpooAk6sAvWq4VeQY0W9v
	 EVBsP0cUEA8/tXQ05cKLXXElr0/uVkawPs3jtOP8IIb/2wybL5EN0pfZ2TtXQj127yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fG/kYjbi";
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5280606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fG/kYjbi
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38754910f39so390087eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228936; x=1797833736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
        b=fG/kYjbiN2HC4B0OUY/0fYimOoAAq+8svxRtyr/iKGr1ZSelv/Vm9mr3GZlZSR8P11
         DaJxtM7k7hzSG0eHHtr3BnrbuR3gnGSbujWhY4MCKnEJmjNXjbBEhE8p+3jLdNTdsXcz
         DVRTbgNaNgrZSErxrS+pplg8O0py1wphb8BzWULBhWDfOPw4oDBeFIGxT3N8hG+avX33
         4Mrwq11Xfk9Y/ezAxEtyv5C6TsY+g5LzfscHojEaHALzjf9ow5G2BaDjUO/i6HNT7mwY
         FoVtPdc7UKcRLh/nTjeYLWLRL+2WoMI/O0UAoVL8WOGHuuvJWvQQMiSNEhUg3Wo7NyAo
         RNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228936; x=1797833736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNdUauSAbeCsKxhJ9vOQNm1gO48jckgvZopn+nJUjcM=;
        b=zwlNgbZbaWCVREdZgnfCwFUNzZLeYUb/4ggX6jROYX/CjM5Fa0wce5nqmIfMVp30PB
         Y7VonrpHX9K/u1fui+3Oie61NJV+fqOPSN/Ii6TH/mYZ6BmXQ1aiJqgbaort39UAk+jQ
         DT1fEW/fsLlDqsefp4IxOndd7MEIOrdUyHsd1+3Q8C/2Zy1J/YORBTejB3DeKoHKE2zU
         2QYXcvLWcncGe+jp1o7cbZ8dOgmcdP0wtqJdLKQCRRGCcn3gUEFjX8Fnu6NLLdhtlImg
         eSF/BdPNXKIDyIaBYAjUdsx/hrlFqPJrsbCPCvvK3MQ442cz1D91nh+3c/3Uekd7I5+N
         ZkdQ==
X-Forwarded-Encrypted: i=1; AL+hErEtuFlS3JYyHW1x6lGl2+5huOOmbUcgrIiVrXuJUHbMI9yzFfgQzPpoBmn4NBy1fYKmbthSUtvj0s3lbcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcJFSCsxBuvsYJgm88ayAROYKz8Vn7QroLNgDGZIDlSnTjIpUR
	kCCnITbqrbVLTB/6gvMrTXIwjRbq7DhcBeQHChol4vS0o8QLtGFXhHn6
X-Gm-Gg: AZFdTZecWzogRAELeD91NDCTcNJc2vKLZMRE/qMnK1uXs7tL8DB1h087DDVDEFe0QT1
	GdLrKeNQb6rbha/ttqREsNXRKkTe/Mi7Cex2x2BXoyWNSWcMZWXFp2LKpGsOrCfXF8P3KKgfBUr
	e1TCYw31MI8gePYF3q9axuPlE4RdonjBViOUo2YVpHRpPYwP0krkuPhi+/VQJ17BD4RR1EIuQu7
	6QlCXNXspoUX6iVyTIGSUBozIcLp5r5E0HmElLdr+B6Do2q/2DkdbS/YC1eCAkhEzTsgsPu/cww
	8i128pZo0OqIaq8cqsg8V3ApUFitOYEElPQiOQIbs8JSlOM/dLfecucBUS2/IiNYz8hIXuilEJx
	VUvQ0/pe8F50317P76LgSRExzGdOr5766vfnz4aY9dwb3T3nzsQ83XfjuNhPqjZewIp5N8RrtgO
	sqLTAzg4FOnkKxjHxXMMMo0pUGYsAJXn7U4MkiDYrw8NPb036vKPahKzr3ccbBO3s9bocvEFmop
	Fh0UlHtOEmy3/mIUGr23MvC8g0Qvze4QwJ8s9g0C5YPANYnM7aOiu93XJ9xB81n+rUQrz76gxVN
	HMac4r9gaayyZyZP5a1XAiCUQub2j/nCCyM2rIQWzZWih8mXIYVFFGhhWztBBIfMWx95/633VEM
	Ik6j9qMSHxtGcT3841TzY/cnVZaWfpZNaw2chVg==
X-Received: by 2002:a05:693c:3b07:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389fc9305b5mr7306604eec.11.1797228935779;
        Sun, 13 Dec 2026 22:15:35 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:35 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 0/2] proc: restrict access to /proc/<pid>/timers
Date: Mon, 14 Dec 2026 06:15:23 +0000
Message-ID: <20261214061525.98810-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

/proc/<pid>/timers prints the sigev_value of each timer as a raw
pointer, and everybody can read it.

Patch 1 makes the file readable by the owner of the task only.

Patch 2 makes a file that was opened before a set-user-ID execve() stop
working, the same way commit 77b9b342af64 ("proc: stop the ksm files at
a privileged execve()") does it for the ksm files.

Changes in v2:
- Patch 2: define exec_id and call proc_exec_id_open() in one statement
  (Alexey)
- Pick up Tested-by for patch 1
- Link to v1: https://lore.kernel.org/r/20261210233538.29552-1-dennylin0707@gmail.com

Hungyu Lin (2):
  proc: restrict access to /proc/<pid>/timers
  proc: stop the timers file at a privileged execve()

 fs/proc/base.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

