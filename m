Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779644;
	b=ExvfagpVp8pypdD3cdOnGoLrzXRz9OUnCJbmyoD9HARsrOI+pCJOXxRWlkPukxHXt6t3
	 dGuzA8jAyaQ6DeNn2zg0tQDcTe67Q54i5AqHayUq7h/bz66yWYxe/mRMZW79eOdcC3s3y
	 I17B1Z9TN7v8dKlKL6DX2qdN7PgJY9lBMeDONHEHd+0o5FFPV+dKA7lbbMEj9FlraxSeA
	 9jXk4SaGRA5gDy+bk0WsHNIWPbEX1wkCv6YJFhWUqXTABGk+irvQLeAUw9gh4gB70ujG3
	 VK2vZvmHDfukcZTriJXFQHjUlQxNKW1Gr3KTmKM9eHQHWaPhasSuffKxVELTqcSE5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779644;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vuGkxJXkAY51fzeRie8qyrjFYLam8IAFhHqAuoB7Gjo=;
	b=DVT0TgbP4UJyo7xhw1ZOkERxgDpMVgB8dSLDmYl+zsCZf2XxkJIV9WK1JnMo24+4hiRN
	 8tN2g4CUcVlmyMMsqS+8L5Jpu0fpCmlmCbXMi2xbJ+rEjaAVPGIFPTvX8N3CIr365sujX
	 PeFg6VoEn+QgMvzbVefKPTvfyIX+TKSQTCqzxpHOn4IAKzbjhEc0dVBos6TGisYo2lYJX
	 AohOx0cFAOj2n+6xX6XMtkvj2Vxf/rM744+cxasOqbCo/FPD2bQ/rPU/QCX5Qi28002O2
	 psXCkFdaUHJLKwIhfMkMhY2Ia+DwD4d/4ZPkEosFgRav3Vll6Joelt366m91wnZHHyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=loJ2GmYT;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7487606A31A;
	Sun, 20 Dec 2026 15:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7487606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=loJ2GmYT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797779639;
	bh=vuGkxJXkAY51fzeRie8qyrjFYLam8IAFhHqAuoB7Gjo=;
	h=From:To:Cc:Subject:Date;
	b=loJ2GmYTpYYq2uLH2rkRKfoPDPM5AFljloOwv/jHM2cYlJO4K9DOZ7twi9ZpQ3bn3
	 yM3c589nLrpF6OcOcF3yIGY1gQ5Hilz5u9zzhXoGSI6BwkKES7OxxViEvoh3TfPiet
	 XHekn1glp+5yaHosdFtNQhuo4TozNXkiD8zHUPZk=
Received: from dDostalker ([183.134.43.151])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 36C38A33; Sun, 20 Dec 2026 23:13:44 +0800
X-QQ-mid: xmsmtpt1797779624tuiqga22d
Message-ID: <tencent_B59498A8CFB8C74A00AFDE73D5895A64E00A@qq.com>
X-QQ-XMAILINFO: OIPiZ4jSkGWAv5lW2OvOomzb924PZjOhTzQKO+Smk85GsEzY0ZoAa3Tybk5GS5
	 FOz/wecQArXYEKTqpvBLfVoGjoJOSOh8uNcH3iJOTno1mHI5Y5gMJdSZm7RkQ2NBaOAtsJ0Tb1aN
	 +PtnmXYpc4VcRO7W+/2YNeNGrl6PWdTdRQfHfFET50VtjnLSHGd8UiuIIozYucl6/+as682PaOiP
	 uEwl2AV5aBlREoagQt/NiiSkwmCtngX2Jj9RWDXR9FPRl6/S8KDG9vq9PzNcm1/cTr9+om04mX7r
	 gYpnhlfYd/HQPLvhFEOx5/CqI5J3/X1hhiWzurfNyeJuWidMarE5YQJ9+65HpEp4eSyJdAOFNezE
	 5iCrJMRItvOs1FSQD3TerLDXyg2JJBx99HrYp/qtu0wKWjzkp/W51IK0Du1Skn8SFoqeGRYH6GeO
	 rHsmuDFSlTO/wCWwGJUZcVWfWYLX0ROgklf3sn8Da1D3X4G/6rA3/CxQ/iJ9qMZpTfQhpz8tF74d
	 M5CLcJLiX4+kugARP2m0EJE0R0ph7A3xK+I1F9gHoN0eLDDe7ncQ2gyYAviiOu8KQPfRghEgYDQv
	 70I64Sc/0pgK9O5CfRUzyMrnc9QhNCkbFT+3LCb8xgPG+qm//Qx+oxQaSRORKSGhUb5oVEdAZj9i
	 1Vk0KzXjrGWB2sptRdzKmgHnYEJ0kEigCgnUYv5kJA/fXqoagyaFzjQfkR+xJb+1+iOmkbhrvk+s
	 g+OX4cuc+za1z5MUMdNQn+Mimxe3TsC/f330yqeseZvKfG+hp5dojKs8LBrAPEElmeAfUyf/aBox
	 HMow1eF3hyK3MuFoP0N62QkBL4f6cY7du+ZCBSCML2LlLBOOM4v9HwlFVJsMGMPo1JS2fyxMqLdc
	 m/oRRrqwUJPkUcC4M6aXUTF0wbMt40Xjr2qC+qU84OBr3/sj3IzE7G0MYx7gT8G1Y+w7iDcARIUj
	 r00jP+EVEkx7N0YqUMtCN+cCAHiqOPj+0j56N76fqQ71+lKKtZ1hJcaKzb/5OmqFG86zLTqdN7OM
	 AiqD/fjR/7e4kUIcW73xd4SSC4XgV669+RH7Tu0c+YBqhNZplyZxGx7wf6K1aYw92wR2a0Bg==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	wy@wyuan.org,
	chao.liu@processmission.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH v3 0/2] docs/zh_CN: translate perf security and LSM BPF docs
Date: Sun, 20 Dec 2026 23:13:37 +0800
X-OQ-MSGID: <20261220151342.68377-1-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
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

This series translates the perf security and LSM BPF documentation
into Simplified Chinese. It links the translations from the admin
guide and subsystem API indexes.

Thanks to Chao Liu and Weijie Yuan for reviewing the series.

Changes in v3:
- Use the revision tracking format recognized by checktransupdate.py
  in both commit messages.
- Drop the unused top-level label from the perf security translation.
- Clarify that access to the monitoring modes must be controlled.
- Reflow paragraphs and match the quotes in the English text.

Changes in v2:
- Fix wording, punctuation and spacing in the perf security translation.
- List untranslated topics in the BPF index.
- Run a full HTML documentation build.

Testing:
- Ran make cleandocs && make htmldocs. Neither patch introduced
  new warnings or errors.
- Verified that checktransupdate.py identifies both source revisions.

Ronghan Yu (2):
  docs/zh_CN: translate admin-guide/perf-security.rst
  docs/zh_CN: translate bpf/prog_lsm.rst

 .../translations/zh_CN/admin-guide/index.rst  |   3 +-
 .../zh_CN/admin-guide/perf-security.rst       | 295 ++++++++++++++++++
 .../translations/zh_CN/bpf/index.rst          |  46 +++
 .../translations/zh_CN/bpf/prog_lsm.rst       | 152 +++++++++
 .../translations/zh_CN/bpf/programs.rst       |  18 ++
 .../translations/zh_CN/subsystem-apis.rst     |   2 +-
 6 files changed, 514 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/admin-guide/perf-security.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/index.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/prog_lsm.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/programs.rst

-- 
2.56.1

