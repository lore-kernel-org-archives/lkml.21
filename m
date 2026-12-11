Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982850;
	b=zSPsE1g4OF8XZsB0oVEO06hNHDzaDJNstUNrBkebZPemjuzZ3l8YHW4000YoibMMyzr4
	 uhH2kAqnCF3Tgb0Ff+FP0jXBUUJxd5KxUJw6UudomB+q2gQhv8o4tCOcactO4YGg4Zyc1
	 JIiGtUYsOMwvPgRndQI5fJQijFiIOW5f/eiWj80pDu6SOKrAJEX+USWJyPRzraL3o9ocP
	 hQkAOuq1Z2jnBg0zfrmOz55mS8VF/ci7nO+poSQqNI5Fq7qxCpO4ZAMyf9seGBuTpHwmW
	 xOoBV7Amcf/f/DmrAUjCG08ZHcTObYJkCSqxRip947ewyo29N46v4ZE4nago25lEXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
	b=PcfxLmhCbA1xGicd0CNRFJoBQnp9hnA3JR9p0O7GXSVZEms8BVO9hmrJ/VTSKGH/BY12
	 GgsK7QQN7l/2fwZZGG1J9Z8caMiC2bPkHVYLDSvif45Ufk20Df90CNzIZbX53i1iVhrp/
	 GPY8l6gK7t1o1918WWUTMFxjzThKXFDUuCLMMPDwamzUOz2+Vtm57OZYdi1xddia8pwQS
	 Qno1KOM9iMWJbzD7g+wxsqPOk8kY4+jinl+99z3Nh2g7n7I/zIjuG5+6PKvPL40/1sRLw
	 5nKPjBrPPuthQTGVWT/lu3PZ1PH+D8ulf5ChEW3eQtOdt7neU1mqNiCgoDtAFBffYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFCC7bBE;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF641606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF641606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFCC7bBE
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso4503655ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982847; x=1797587647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
        b=JFCC7bBEvCL4/DAKn70Weu8z6GHrhi/eMaC9dJhkky5nR8+zJpe+lq1vrmJevKxNu1
         bCa9P9Eh03jzmXAn949Z2R+rEikv+BW1nJOF5ox7eOhVEHqwn8hW5JfPA5UFSVQ8WDbT
         uiPuyhNOhPdfTl820193DhFi1Yimsl/raw8fxjlZ6ZKgLDR+aCpBHJM5bDdeMCGvu4uw
         Gv6Y33UtocmtQppTxx1soO5svntnALnnLhJtlT9OjgOexqoSUAZv7PQYfbbgSRAIVtuz
         xhK1LUIhyl4+N75Pz3x5+SmmiZ0oFgoJFB01elixx3WEmT6ZHbH0qoDdy9dW3sRC4ZvC
         FPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982847; x=1797587647;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
        b=W083MDRP0B2B21+9zoQ8r/7Fo42JeJudPmhMMPVmvPj3iUYjzjW9th849PCWP5OTvr
         SqJRC4yW6YT9Lr6MY5mGMx6MlW978b8o7FVZkTgshEIS9T8zghorY230G6Me3v5tUF48
         NFxs1Gq09Fwz3O3zDvLda7Ge1O21K48Yx3AViOHvXKql8TY6Gsym0OwJoz4OdOZO7qdC
         eX3X//EpzNLyv+MgyHvWAUmEO5g3iWmn+6oTuePSevbSBZeXcYfJkkS/lijEbvNXvs7A
         zvogTyCOBoLYqR1ykI7IgamdK5SwURRyDQiDBDQgHRgaDzUtS0sH80ZE37XwVvuOiXyf
         5axA==
X-Forwarded-Encrypted: i=1; AL+hErGpyXxXZ8l/UvZa0ZZ0hLO5TrVn9lRItpIapdpe/J73mUvkvUqQRRfwuNTxYqwhKslQQvd5w+s6ZUTEN24=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq3drZNUjyqfJmu5DlVIVX9GMqo5E8zMboCg/YJG4SHjY92qnM
	SxaP4uuod2WAGQ0SzXBAqSLQkUhWc8cb4bZzwH9kFulgAiuN+4DgX0pN
X-Gm-Gg: AZFdTZfyR4K3ft4KsO+4VWM81nSwNswj1ozNGsI9RW+OKevxIsOT596dq5qWDVGmECw
	tI9yEUU+eZy5r/f7Chue2skZFSRI1RfjlC4F+Zd7OzC9GUwx36+fIUhjeLM7EgDcNMCQiG/rBwG
	i3cxwQXVo3DHUJ9S8gcsNeZ7aTpT6Jj942vabTNo9NKxO3B+Lxp3lUjWLMwzbEX8Nw1VavW3WH4
	3r7LcRrfsJe5X8f7/bpl6p8lMmwJXP7ymvcvgCuGD3zA6ucfUON28/vfcPI9jGq1/qXZGD/BBhp
	9Ld0KRzVQis8GaKlfHai3BJEUSFyt2G0jnUUu8Qo1I6TI0zvv67xY0fGgiYq22YZmMf1CQ4LiDM
	aqsR8M4HnUiNCDe8/ujw2dlGaudESKwRXidYn/bTSjZyPkWFeato8mWh5dqHt76YXi6KU+qgbhw
	6X+2udVyoUtNlOZvwe1kX+9SbFQdq62f+ulUrhj7OzJNbGY0qyi0Fca0jdUsQTf3tYMxokXXjiW
	5gBNzoOhUlDCIUXdQS4646tWWz2UD8qvzJNEpuSGxxYotH2NFUDwhob76j2Knu2BYnv/oLrzkQz
	XfIIagMkT+zAxA32rivGgI8ywbLRXb3jLwxEVbtXGL6Xn55DTYGqqpQMLNk6Q4LPLpCnWnkU7bH
	1i5wOFc5RZT/nC1imMh+EDkoeZEwaMEOcUPo=
X-Received: by 2002:a17:903:b50:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f47b7e7e4dmr22094945ad.11.1796982847262;
        Fri, 11 Dec 2026 01:54:07 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:06 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 05/10] docs/translations/vi_VN: add maintainer and MAINTAINERS entry
Date: Fri, 11 Dec 2026 09:53:28 +0000
Message-ID: <20261211095342.53762-5-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
References: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/index.rst | 8 +++-----
 MAINTAINERS                                | 6 ++++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 626061b968af..9d7b6801dea6 100644
--- a/Documentation/translations/vi_VN/index.rst
+++ b/Documentation/translations/vi_VN/index.rst
@@ -10,7 +10,7 @@ Tài liệu nhân Linux bằng tiếng Việt
 
 	\kerneldocCJKoff
 
-:người duy trì: (chưa có; xem mục "Đóng góp" bên dưới)
+:người duy trì: bobbyshop-vui <akirasumeragi699@gmail.com>
 
 Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
 giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
@@ -56,10 +56,8 @@ Anh, bạn có thể nhờ người duy trì bản dịch giúp đỡ.
 Đóng góp
 ========
 
-Bản dịch tiếng Việt đang tìm người duy trì. Nếu bạn muốn nhận vai trò này,
-hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:người duy trì:`` ở đầu
-tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
-của mã nguồn.
+Mọi đóng góp cho bản dịch tiếng Việt (bản dịch mới, cập nhật, sửa lỗi) xin gửi
+tới người duy trì ở trên, đồng gửi danh sách thư linux-doc@vger.kernel.org.
 
 Làm việc với cộng đồng phát triển
 =================================
diff --git a/MAINTAINERS b/MAINTAINERS
index adb803905dee..c5af93e1c7f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29566,6 +29566,12 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vidtv/*
 
+VIETNAMESE TRANSLATION
+M:	bobbyshop-vui <akirasumeragi699@gmail.com>
+L:	linux-doc@vger.kernel.org
+S:	Maintained
+F:	Documentation/translations/vi_VN/
+
 VIMC VIRTUAL MEDIA CONTROLLER DRIVER
 M:	Shuah Khan <skhan@linuxfoundation.org>
 R:	Kieran Bingham <kieran.bingham@ideasonboard.com>
-- 
2.56.0

